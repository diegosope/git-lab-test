$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing, System.Windows.Forms
Add-Type -ReferencedAssemblies System.Drawing,System.Drawing.Common,System.Drawing.Primitives,System.Collections,System.Linq,System.Runtime,System.Runtime.InteropServices -TypeDefinition @'
using System; using System.Text; using System.Collections.Generic; using System.Runtime.InteropServices;
public static class W {
 public delegate bool P(IntPtr h, IntPtr l);
 [StructLayout(LayoutKind.Sequential)] public struct R { public int L,T,Rr,B; }
 [DllImport("user32.dll")] public static extern bool EnumWindows(P p, IntPtr l);
 [DllImport("user32.dll")] public static extern bool EnumChildWindows(IntPtr h, P p, IntPtr l);
 [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
 [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetClassName(IntPtr h, StringBuilder s, int n);
 [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessage(IntPtr h, uint m, IntPtr w, IntPtr l);
 [DllImport("user32.dll", CharSet=CharSet.Unicode, EntryPoint="SendMessageW")] public static extern IntPtr SendStr(IntPtr h, uint m, IntPtr w, string l);
 [DllImport("user32.dll")] public static extern bool PostMessage(IntPtr h, uint m, IntPtr w, IntPtr l);
 [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
 [DllImport("user32.dll")] public static extern IntPtr GetParent(IntPtr h);
 [DllImport("user32.dll")] public static extern int GetDlgCtrlID(IntPtr h);
 [DllImport("user32.dll")] public static extern uint GetDpiForWindow(IntPtr h);
 [DllImport("user32.dll")] public static extern bool SetProcessDpiAwarenessContext(IntPtr v);
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h, IntPtr a, int x, int y, int w, int t, uint f);
 [DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint a, int p, IntPtr v, uint f);
 [DllImport("user32.dll")] public static extern bool SetSysColors(int n, int[] e, int[] c);
 [DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
 [DllImport("dwmapi.dll")] public static extern int DwmGetWindowAttribute(IntPtr h, int a, out R r, int s);
 [StructLayout(LayoutKind.Sequential, CharSet=CharSet.Unicode)] public struct DM { [MarshalAs(UnmanagedType.ByValTStr,SizeConst=32)] public string n; public short sv,dv,sz,ex; public int f; public int px,py,o,fo; public short c,d,y,tt,co; [MarshalAs(UnmanagedType.ByValTStr,SizeConst=32)] public string fn; public short lp; public int bpp,w,h,fl,fr,a,b,c2,d2,e2,f2,g2,h2; }
 [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern bool EnumDisplaySettings(string d, int m, ref DM v);
 [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int ChangeDisplaySettings(ref DM v, int f);
 public static string Big(){ string o=""; DM best=new DM(); int bw=0;
  for(int i=0;;i++){ DM d=new DM(); d.sz=(short)Marshal.SizeOf(typeof(DM)); if(!EnumDisplaySettings(null,i,ref d)){ o+="modes "+i+" size "+d.sz+"; "; break; } if(d.w*d.h>bw){bw=d.w*d.h;best=d;} }
  if(bw>0){ o+="best "+best.w+"x"+best.h+" result "+ChangeDisplaySettings(ref best,0); } return o; }
 public static string T(IntPtr h){ var s=new StringBuilder(600); GetWindowText(h,s,600); return s.ToString(); }
 public static string C(IntPtr h){ var s=new StringBuilder(200); GetClassName(h,s,200); return s.ToString(); }
 public static List<IntPtr> Top(){ var l=new List<IntPtr>(); EnumWindows((h,x)=>{l.Add(h);return true;},IntPtr.Zero); return l; }
 public static List<IntPtr> Kids(IntPtr p){ var l=new List<IntPtr>(); EnumChildWindows(p,(h,x)=>{l.Add(h);return true;},IntPtr.Zero); return l; }
}
'@
[void][W]::SetProcessDpiAwarenessContext([IntPtr]-4)
# Bigger screen and 200 % scaling, so the window has enough pixels for print
[W]::Big()
"screen: $([Windows.Forms.SystemInformation]::PrimaryMonitorSize)"
"scaling: " + [W]::SystemParametersInfo(0x9F,[int]$env:ESCALA,[IntPtr]::Zero,1)
[void][W]::SystemParametersInfo(0x14,0,[Runtime.InteropServices.Marshal]::StringToHGlobalUni(''),1)
[void][W]::SetSysColors(1,@(1),@(0xFFFFFF)); Start-Sleep 3
# Official installer
$rel=Invoke-RestMethod https://api.github.com/repos/git-for-windows/git/releases/latest -Headers @{Authorization="Bearer $env:GH_TOKEN"}
$a=$rel.assets | ? name -match '^Git-[\d.]+-64-bit\.exe$'; "installer: $($a.name) $($a.browser_download_url)"
$exe="C:\setup\$($a.name)"; mkdir C:\setup -Force | Out-Null; Invoke-WebRequest $a.browser_download_url -OutFile $exe
$h=(Get-FileHash $exe).Hash.ToLower(); "sha256: $h  published: $($a.digest)"; if($a.digest -ne "sha256:$h"){throw 'hash'}
$s=Get-AuthenticodeSignature $exe; "signature: $($s.Status) $($s.SignerCertificate.Subject)"; if($s.Status -ne 'Valid'){throw 'signature'}
# This throwaway machine comes with Git: remove it to see what a new user sees
$u='C:\Program Files\Git\unins000.exe'; if(Test-Path $u){ Start-Process $u '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART' -Wait; Start-Sleep 8 }
if(Test-Path 'C:\Program Files\Git'){ "left over: " + ((gci 'C:\Program Files\Git' -Name) -join ', '); Remove-Item 'C:\Program Files\Git' -Recurse -Force }
"Git present after removal: $(Test-Path 'C:\Program Files\Git\bin\git.exe')"
# Plain white window behind the installer
$f=New-Object Windows.Forms.Form; $f.FormBorderStyle='None'; $f.BackColor='White'; $f.StartPosition='Manual'; $f.Bounds=[Windows.Forms.SystemInformation]::VirtualScreen; $f.ShowInTaskbar=$false; $f.Show(); [Windows.Forms.Application]::DoEvents()
Start-Process $exe
function Win { [W]::Top() | ? { [W]::C($_) -eq 'TWizardForm' -and [W]::IsWindowVisible($_) } | select -First 1 }
$w=$null; foreach($k in 1..60){ Start-Sleep 1; $w=Win; if($w){break} }
if(!$w){ [W]::Top() | ? {[W]::IsWindowVisible($_)} | % { "$([W]::C($_)) | $([W]::T($_))" }; throw 'no window' }
"title: $([W]::T($w))  dpi: $([W]::GetDpiForWindow($w))"
function Vis { [W]::Kids($w) | ? { [W]::IsWindowVisible($_) } }
function Btn($t){ Vis | ? { [W]::C($_) -match 'Button' -and ([W]::T($_) -replace '&','') -match $t } | select -First 1 }
function Page { (Vis | % { [W]::T($_) } | ? { $_ }) -join ' | ' }
function Shot($n){
  [void][W]::SetWindowPos($w,[IntPtr]-1,60,40,0,0,1); [void][W]::SetWindowPos($f.Handle,[IntPtr]-1,0,0,0,0,0x13); [Windows.Forms.Application]::DoEvents(); [void][W]::SetWindowPos($w,[IntPtr]-1,60,40,0,0,1); [void][W]::SetForegroundWindow($w); [void][W]::SetCursorPos(5,5); 1..10 | % { Start-Sleep -Milliseconds 200; [Windows.Forms.Application]::DoEvents() }
  $r=New-Object W+R; [void][W]::DwmGetWindowAttribute($w,9,[ref]$r,16)
  $b=New-Object Drawing.Bitmap ($r.Rr-$r.L),($r.B-$r.T); $g=[Drawing.Graphics]::FromImage($b); $g.CopyFromScreen($r.L,$r.T,0,0,$b.Size)
  $f="C:\setup\$n.png"; $b.Save($f,[Drawing.Imaging.ImageFormat]::Png); "shot $n $($b.Width)x$($b.Height)"
  "@@IMG $n"; $x=[Convert]::ToBase64String([IO.File]::ReadAllBytes($f)); for($q=0;$q -lt $x.Length;$q+=3000){$x.Substring($q,[Math]::Min(3000,$x.Length-$q))}; "@@END $n" }
$hecho=0
foreach($k in 1..14){
  Start-Sleep 1; [W]::Top() | ? {[W]::IsWindowVisible($_) -and [W]::C($_) -eq '#32770'} | % { "DIALOG: $([W]::T($_)) | " + (([W]::Kids($_) | % {[W]::T($_)}) -join ' | ') }; $kids=Vis; "--- page $k : $(Page)"
  $combo=$kids | ? {[W]::C($_) -match 'ComboBox'} | select -First 1
  if($combo -and [int][W]::SendMessage($combo,0x146,[IntPtr]::Zero,[IntPtr]::Zero) -gt 5 -and $hecho -eq 0){
    $ix=[W]::SendStr($combo,0x14C,[IntPtr]-1,'Use the Nano editor by default'); [void][W]::SendMessage($combo,0x14E,$ix,[IntPtr]::Zero)
    [void][W]::SendMessage([W]::GetParent($combo),0x111,[IntPtr](0x10000 -bor ([W]::GetDlgCtrlID($combo) -band 0xFFFF)),$combo); Start-Sleep 1; "after: $(Page)"; Shot 'win-01-editor'; $hecho=1 }
  $r1=$kids | ? {[W]::T($_) -match '^&?Override the default branch'} | select -First 1
  if($r1){ [void][W]::PostMessage($r1,0xF5,[IntPtr]::Zero,[IntPtr]::Zero); Shot 'win-02-main-branch'; $hecho=2 }
  $r2=$kids | ? {[W]::T($_) -match '^&?Checkout as-is, commit Unix'} | select -First 1
  if($r2){ [void][W]::PostMessage($r2,0xF5,[IntPtr]::Zero,[IntPtr]::Zero); Shot 'win-03-line-endings'; $hecho=3; break }
  if(Btn '^Install$'){ 'Install button reached: stop'; break }
  [Windows.Forms.Application]::DoEvents(); $n=Btn '^Next'; if(!$n){ 'no Next button'; Shot "problem-$k"; break }
  [void][W]::PostMessage($n,0xF5,[IntPtr]::Zero,[IntPtr]::Zero)
}
$c=Btn '^Cancel'; if($c){ [void][W]::PostMessage($c,0xF5,[IntPtr]::Zero,[IntPtr]::Zero); Start-Sleep 2; [Windows.Forms.SendKeys]::SendWait('%y'); Start-Sleep 3 }
"installer still open: $([bool](Win))   Git installed: $(Test-Path 'C:\Program Files\Git\bin\git.exe')"
