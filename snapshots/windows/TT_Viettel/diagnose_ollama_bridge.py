from pathlib import Path
p = Path.home() / 'fusiondv-cva6-integration-v110/tools/cva6_coverage_plan_v113.py'
s = p.read_text()
old = '            "} catch { [Console]::Error.WriteLine($_.Exception.Message); exit 1 }\\n"'
new = '''            "} catch {\\n"
            " [Console]::Error.WriteLine($_.Exception.Message)\\n"
            " if ($_.Exception.Response) {\\n"
            "  try { $reader=New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream()); [Console]::Error.WriteLine($reader.ReadToEnd()); $reader.Dispose() } catch {}\\n"
            " }\\n"
            " exit 1\\n"
            "}\\n"'''
if old in s:
    s = s.replace(old, new)
s = s.replace('            " [Console]::Error.WriteLine($_.Exception.Message)\\n"', '            " [Console]::Error.WriteLine($_.Exception.Message); [Console]::Error.WriteLine($_.ErrorDetails.Message)\\n"')
p.write_text(s, encoding='utf-8')
