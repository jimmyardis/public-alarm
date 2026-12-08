import unittest
from pipelines.metrics import attention_share,redundancy,evidence_density
class Tests(unittest.TestCase):
 def test_share(self):
  self.assertEqual(attention_share(2,10),.2); self.assertIsNone(attention_share(0,0))
  with self.assertRaises(ValueError): attention_share(11,10)
 def test_lineage(self):
  self.assertEqual(redundancy(['a','a','b','b']),.5); self.assertIsNone(redundancy(['a',None]))
 def test_evidence(self):
  self.assertEqual(evidence_density(['supported','unsupported']),.5); self.assertIsNone(evidence_density(['unreviewed']))
