import unittest
from pipelines.discover import detect
from pipelines.monthly_loc import params
class Discovery(unittest.TestCase):
 def rows(self):
  return [dict(term='test',panel='fixture',month=f'1918-{m:02}',hits=10,pages=1000) for m in range(1,13)]+[dict(term='test',panel='fixture',month='1919-01',hits=100,pages=1000)]
 def test_spike(self): self.assertEqual(len(detect(self.rows())),1)
 def test_gap(self): self.assertEqual(detect(self.rows()[1:]),[])
 def test_volume(self):
  r=self.rows();r[-1].update(hits=100,pages=10000);self.assertEqual(detect(r),[])
 def test_duplicate(self):
  r=self.rows();self.assertRaises(ValueError,detect,r+r)
 def test_params(self):
  self.assertEqual(params(1920,2,'sn83045462','test')['end_date'],'1920-02-29');self.assertNotIn('qs',params(1920,2,'sn83045462'))
