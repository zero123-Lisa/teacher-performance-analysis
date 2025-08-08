# 教师试听课转化分析项目

## 一、这个项目是干啥的？
帮学校看老师试听课的转化效果，找出谁教得好、谁需要改进。


## 二、有哪些文件？怎么用？
1. generate_trial_data.py  
   → 作用：自动造一些假数据（给电脑看的，不用管）  
   → 怎么用：双击运行，等着出数据  

2. trial_conversion.sql  
   → 作用：从数据库里挑出近30天的试听课数据，算转化率  
   → 怎么用：复制到 Navicat/MySQL Workbench 里，点“运行”  

3. Trial_Conversion_Dashboard.pbix  
   → 作用：用图表看分析结果（给人看的！）  
   → 怎么用：双击打开，点“刷新”按钮更新数据  

4. README.md  
   → 作用：你现在看的这份说明（别删！）  


## 三、最有用的功能
打开 Trial_Conversion_Dashboard.pbix 后：  
- 拖“lesson_date”选日期 → 只看那天的老师表现  
- 点“TOP 20%” → 直接看最厉害的老师咋教的  


## 四、出问题了咋办？
- 数据不动了：点 Power BI 上面的“刷新”按钮  
- 日期选了没反应：检查 trial_conversion.sql 里的“lesson_date”单词咋写的（别拼错！）  


**重要**：保存这份文件到 Project1 文件夹里，和其他文件一起拖到 GitHub！