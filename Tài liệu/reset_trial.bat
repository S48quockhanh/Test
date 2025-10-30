REM Xóa thư mục eval có khóa cấp phép và options.xml có chứa tham chiếu đến nó
đối với  %%I  trong ( " WebStorm " , " IntelliJ " , " CLion " , " Rider " , " GoLand " , " PhpStorm " , " Resharper " , " PyCharm " ) làm (
    đối với /d %%a  trong ( " %USERPROFILE% \. %%I * " ) thì làm (
        rd /s /q " %%a /config/eval "
        xóa /q " %%a \config\options\other.xml "
    )
)

REM Xóa khóa sổ đăng ký và thư mục jetbrains (không chắc chắn nếu cần thiết nhưng vẫn vậy)
rmdir /s /q " %APPDATA% \JetBrains "
reg xóa " HKEY_CURRENT_USER\Software\JavaSoft " /f