import zipfile
import re
import os
import json
import shutil
from xml.etree import ElementTree

def extract_docx(docx_path, output_dir):
    if not os.path.exists(output_dir):
        os.makedirs(output_dir)

    assets_dir = os.path.join(output_dir, "assets")
    if not os.path.exists(assets_dir):
        os.makedirs(assets_dir)

    content = {"text": [], "images": [], "image_map": {}}

    with zipfile.ZipFile(docx_path, 'r') as z:
        # Extract Images
        for file in z.namelist():
            if file.startswith("word/media/"):
                original_filename = os.path.basename(file)
                target_path = os.path.join(assets_dir, original_filename)
                with open(target_path, "wb") as f:
                    f.write(z.read(file))
                content["images"].append(original_filename)

        # Extract Text
        try:
            xml_content = z.read('word/document.xml')
            tree = ElementTree.fromstring(xml_content)
            
            ns = {'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'}
            
            # Relation map (rId -> image target)
            # We need word/_rels/document.xml.rels to map <w:drawing>...<a:blip r:embed="rIdX"> to the image file
            rels_content = z.read('word/_rels/document.xml.rels')
            rels_tree = ElementTree.fromstring(rels_content)
            rels_ns = {'rel': 'http://schemas.openxmlformats.org/package/2006/relationships'}
            
            rid_to_target = {}
            for rel in rels_tree.findall('.//rel:Relationship', rels_ns):
                rid = rel.get('Id')
                target = rel.get('Target')
                # Target is usually "media/image1.jpeg"
                if "media/" in target:
                   rid_to_target[rid] = os.path.basename(target)

            # Now iterate paragraphs and find text AND images in order
            for p in tree.findall('.//w:p', ns):
                # Text
                texts = [node.text for node in p.findall('.//w:t', ns) if node.text]
                p_text = "".join(texts).strip()
                
                # Images in this paragraph?
                # Look for <a:blip r:embed="...">
                # Namespace for drawing is usually 'a' = http://schemas.openxmlformats.org/drawingml/2006/main
                # but ElementTree search is easier with wildcards or direct tag names
                # Regex might be simpler for "r:embed"
                
                # Check raw xml of the paragraph for rId
                p_xml = ElementTree.tostring(p, encoding='unicode')
                img_rids = re.findall(r'r:embed="(rId\d+)"', p_xml)
                
                p_images = []
                for rid in img_rids:
                    if rid in rid_to_target:
                        p_images.append(rid_to_target[rid])

                if p_text or p_images:
                    content["text"].append({
                        "text": p_text,
                        "images": p_images
                    })

        except Exception as e:
            content["error"] = str(e)

    return content

if __name__ == "__main__":
    source_file = "source_event.docx"
    output_dir = "frontend/public" 
    
    try:
        data = extract_docx(source_file, "temp_extraction_v2")
        
        final_assets_path = "frontend/public/assets/real"
        if not os.path.exists(final_assets_path):
            os.makedirs(final_assets_path)
            
        # Move images
        for img in data["images"]:
            src = os.path.join("temp_extraction_v2", "assets", img)
            dst = os.path.join(final_assets_path, img)
            if not os.path.exists(dst): 
                shutil.move(src, dst)
        
        # Save JSON with UTF-8
        with open("extracted_data.json", "w", encoding="utf-8") as f:
            json.dump(data, f, indent=2, ensure_ascii=False)
            
        print("Done. Saved to extracted_data.json")
        
    except Exception as e:
        print(f"Error: {e}")
