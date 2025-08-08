# 功能说明：生成教师表和试听课表模拟数据
# 风险提示：确保已安装pandas库（pip install pandas）

import pandas as pd
import numpy as np
from datetime import datetime, timedelta

# 1. 生成230位教师
teachers = pd.DataFrame({
    "teacher_id": range(1, 231),
    "teacher_name": [f"Teacher_{i}" for i in range(1, 231)]
})

# 2. 生成300节试听课（仅40位教师有记录）
np.random.seed(42)  # 固定随机种子
active_teachers = np.random.choice(teachers['teacher_id'], 40, replace=False)  # 随机选40位活跃教师

trial_data = []
for _ in range(300):
    teacher = np.random.choice(active_teachers)
    date = datetime.now() - timedelta(days=np.random.randint(1, 30))  # 30天内随机日期
    converted = np.random.choice([0,1], p=[0.6, 0.4])  # 60%未转化，40%转化
    trial_data.append({
        "lesson_id": _ + 1,
        "teacher_id": teacher,
        "student_id": np.random.randint(1000, 9999),
        "lesson_date": date.strftime("%Y-%m-%d"),
        "is_converted": converted
    })

trials = pd.DataFrame(trial_data)

# 3. 保存CSV（后续导入MySQL）
teachers.to_csv("teachers.csv", index=False)
trials.to_csv("trial_lessons.csv", index=False)
print("模拟数据生成完成！")

