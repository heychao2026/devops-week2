import json
import sys

with open("model.json", "r") as f:
    model = json.load(f)

print(f"🔍 Evaluating model v{model['version']}...")
print(f"📊 Accuracy: {model['accuracy']}")

# 门禁：准确率 < 0.90 就失败，阻断后续部署
if model['accuracy'] >= 0.90:
    print("✅ Model PASSED evaluation threshold (>= 0.90)")
    sys.exit(0)
else:
    print("❌ Model FAILED evaluation threshold (< 0.90)")
    sys.exit(1)
