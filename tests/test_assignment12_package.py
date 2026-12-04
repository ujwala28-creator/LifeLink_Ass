import unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
class Assignment12PackageTests(unittest.TestCase):
 def test_six_pages(self):
  for p in ['index.html','find.html','register.html','login.html','dashboard.html','requests.html']: self.assertTrue((ROOT/p).exists())
 def test_shared_assets(self):
  for p in ['portal.css','portal.js','config.js','supabase-schema.sql']: self.assertTrue((ROOT/p).exists())
 def test_all_pages_load_shared_script(self):
  for p in ['index.html','find.html','register.html','login.html','dashboard.html','requests.html']: self.assertIn('portal.js',(ROOT/p).read_text())
 def test_database_rls(self): self.assertIn('enable row level security',(ROOT/'supabase-schema.sql').read_text().lower())
if __name__=='__main__': unittest.main(verbosity=2)
