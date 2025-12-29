import zipfile
import re
import os
import json
import shutil
from xml.etree import ElementTree

def extract_docx(docx_path, output_dir):
    """
    Extracts text and images from a DOCX file without requiring python-docx.
    DOCX is a zip file containing XMLs.
    """
    if not os.path.exists(output_dir):
        os.makedirs(output_dir)

    assets_dir = os.path.join(output_dir, "assets")
    if not os.path.exists(assets_dir):
        os.makedirs(assets_dir)

    content = {"text": [], "images": []}

    with zipfile.ZipFile(docx_path, 'r') as z:
        # 1. Extract Images
        # Images are usually in word/media/
        for file in z.namelist():
            if file.startswith("word/media/"):
                original_filename = os.path.basename(file)
                # target path
                target_path = os.path.join(assets_dir, original_filename)
                with open(target_path, "wb") as f:
                    f.write(z.read(file))
                content["images"].append(original_filename)

        # 2. Extract Text
        # Main text in word/document.xml
        try:
            xml_content = z.read('word/document.xml')
            tree = ElementTree.fromstring(xml_content)
            
            # Namespace map usually needed, but generic search might work
            # Verify namespaces
            namespaces = dict([node for _, node in ElementTree.iterparse(io.BytesIO(xml_content), events=['start-ns'])])
            
            # Text is in <w:t> tags
            # Simple regex implementation for robustness against XML parsing issues without deps
            xml_str = xml_content.decode('utf-8')
            # Rudimentary paragraph extraction
            # Look for <w:p> ... </w:p>
            # Inside p, allow multiple <w:t>
            
            paragraphs = []
            # This regex captures text inside <w:t> tags
            text_matches = re.findall(r'<w:t[^>]*>(.*?)</w:t>', xml_str)
            # This is very raw. Better to structure by paragraph if possible.
            # But continuous text is often enough to find title/rules.
            
            # A cleaner logic with ElementTree
            # Define namespace
            ns = {'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'}
            for p in tree.findall('.//w:p', ns):
                texts = [node.text for node in p.findall('.//w:t', ns) if node.text]
                if texts:
                    paragraphs.append("".join(texts))
            
            content["text"] = paragraphs

        except Exception as e:
            content["error"] = str(e)

    return content

if __name__ == "__main__":
    source_file = "source_event.docx"
    output_dir = "frontend/public" # Extract images directly to public assets
    
    # We will extract into a specific folder to avoid clutter, then move
    import io
    
    print(f"Processing {source_file}...")
    try:
        data = extract_docx(source_file, "temp_extraction")
        
        # Move images to frontend/public/assets/docx_extracted/
        final_assets_path = "frontend/public/assets/real"
        if not os.path.exists(final_assets_path):
            os.makedirs(final_assets_path)
            
        for img in data["images"]:
            src = os.path.join("temp_extraction", "assets", img)
            dst = os.path.join(final_assets_path, img)
            shutil.move(src, dst)
            
        # Update image paths in data
        data["mapped_images"] = [f"real/{img}" for img in data["images"]]
        
        # Output JSON
        print("---EXTRACTED_JSON_START---")
        print(json.dumps(data, indent=2, ensure_ascii=False))
        print("---EXTRACTED_JSON_END---")
        
    except Exception as e:
        print(f"Error: {e}")
