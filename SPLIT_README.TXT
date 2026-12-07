M.U.T.-III (SEW23061) with Mini VCI fix - split copy
====================================================

This folder is a copy of the install disc. No file is larger than 25 MB.
Files that were larger are cut into parts: name.001, name.002, ...

How to install
  Run MUT3_Install.bat, same as on the disc.
  It first builds a full copy in C:\MUT3_SETUP (about 2.9 GB, a few minutes),
  checks every joined file (size and MD5), then starts the normal setup from there.
  This folder is not changed, so it also works from read-only media.
  A second run uses the full copy that is already there.

After install
  You can delete C:\MUT3_SETUP.

Only want the full copy (for Tools\, MUT-3 SE\, UNINSTALLER\)?
  Run MUT3_Join_Only.bat, then use C:\MUT3_SETUP.

Notes
  - Do not delete the *.0?? part files or SPLIT_FILES.TXT (list of all files, used
    to check that the full copy is complete).
  - If setup says a file is missing, antivirus may have removed it. Some antivirus
    programs dislike the Mini VCI driver setup, INSTALL\MINIVCI\MVCIDRV.EXE.
  - Three folders on the disc hold the same SQL Server setup files. Their parts are
    stored once and copied to the other folders when the full copy is built.
  - Join by hand: copy /b name.001+name.002+... name
  - To use another folder for the full copy: set MUT3_STAGE_DIR=D:\some\folder

Split files (size in bytes, parts, MD5 of the joined file)
  INSTALL\MINIVCI\NDP40.EXE
      50449456 bytes, 3 parts, MD5 251743dfd3fda414570524bac9e55381
  INSTALL\MINIVCI\NDP48.EXE
      121307088 bytes, 6 parts, MD5 7d2b599470e34481138444866b7e4ea6
  INSTALL\MUT3DIAG_V\data2.cab
      58872081 bytes, 3 parts, MD5 bcfa6b3c977b28be046fbb2c3efaf5f3
  INSTALL\MUT3DIAG_V\en_sql_server_2014_express_with_service_pack_1_x86_x64_6673935.exe
      278008584 bytes, 12 parts, MD5 3cef695244ad16e241debf7bdfa5eda7
      also copied to INSTALL\NEWDBIN0_V
      also copied to INSTALL\NEWDBIN_V
  INSTALL\MUT3DIAG_V\SQLEXPR32.EXE
      38220656 bytes, 2 parts, MD5 cc50972311e47c2166b3feec0675211f
      also copied to INSTALL\NEWDBIN0_V
      also copied to INSTALL\NEWDBIN_V
  INSTALL\MUT3DIAG_V\SQLEXPR32_x86_ENU.exe
      74524000 bytes, 4 parts, MD5 2019a6394520a2bd3510d90ce69e05a0
      also copied to INSTALL\NEWDBIN0_V
      also copied to INSTALL\NEWDBIN_V
  INSTALL\MUT3DIAG_V\SQLEXPR32SP2_x86_ENU.exe
      115763632 bytes, 5 parts, MD5 01d53a5e1971d25eca27a72fececbee4
      also copied to INSTALL\NEWDBIN0_V
      also copied to INSTALL\NEWDBIN_V
  INSTALL\MUT3DIAG_V\MSDE\Setup\SqlRun.cab
      27395428 bytes, 2 parts, MD5 cc13229ffd2d3d03606e5a2d085cc254
      also copied to INSTALL\NEWDBIN0_V\MSDE\Setup
      also copied to INSTALL\NEWDBIN_V\MSDE\Setup
  INSTALL\RESOURCES\SRC\MUT3.cab
      128520961 bytes, 6 parts, MD5 bc72a9cf4517259b460eda365839f9fc
  INSTALL\RESOURCES_U\SRC\MUT3.cab
      156914086 bytes, 7 parts, MD5 fbc35b45a8a10ffe241990fe3cf0cd73
  INSTALL\SE\SRC\MUT3_SE.zip
      181429827 bytes, 8 parts, MD5 1ea4d0da7e2bee52b9f7cb5abeee60dc
  Tools\All_DTC_PRINT\All_DTC_PRINT.exe
      26979840 bytes, 2 parts, MD5 8dc35e4e76ef0c6f75682110ba095f49
  Tools\VCI-3\setup.exe
      281570398 bytes, 12 parts, MD5 1158f4df1124127be4b1d74e954b8990
