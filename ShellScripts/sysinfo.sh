#!/usr/bin/env bash
# Author: Nayasa | Roll No: 2601840005 | Section-A

echo "=========================================="
echo "Name: Nayasa | Roll No: 2601840005 | Date: $(date)"
echo "=========================================="

CPU_INFO=$(powershell -NoProfile -Command "\$c = Get-CimInstance Win32_Processor | Select-Object -First 1; \$c.Name + ' | Cores: ' + \$c.NumberOfCores")
echo "CPU: ${CPU_INFO}"

powershell -NoProfile -Command "\$os = Get-CimInstance Win32_OperatingSystem; \$tot = [math]::Round(\$os.TotalVisibleMemorySize/1MB, 2); \$free = [math]::Round(\$os.FreePhysicalMemory/1MB, 2); \$used = [math]::Round(\$tot - \$free, 2); 'Memory: Total = ' + \$tot + ' GB | Used = ' + \$used + ' GB'"

echo "Top 3 Processes by CPU:"
powershell -NoProfile -Command "Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 Name, Id, CPU | Format-Table -AutoSize"

echo "=========================================="
echo "Report generated successfully."
