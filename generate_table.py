#!/usr/bin/env python3
import random
import string

# 生成随机文件名
filename = ''.join(random.choices(string.ascii_lowercase, k=8)) + '.tex'

# LaTeX三线表代码
latex_code = r'''% 三线表示例
\documentclass{article}
\usepackage{booktabs}
\usepackage{ctex} % 中文支持

\begin{document}

\begin{table}[htbp]
\centering
\caption{示例三线表}
\label{tab:example}
\begin{tabular}{ccc}
\toprule
\textbf{列1} & \textbf{列2} & \textbf{列3} \\
\midrule
数据1 & 数据2 & 数据3 \\
数据4 & 数据5 & 数据6 \\
数据7 & 数据8 & 数据9 \\
\bottomrule
\end{tabular}
\end{table}

\end{document}
'''

# 保存文件
with open(filename, 'w', encoding='utf-8') as f:
    f.write(latex_code)

print(f'文件已保存为: {filename}')
