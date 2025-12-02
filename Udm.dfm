object dm: Tdm
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 157
  Width = 191
  object cnnmy: TFDConnection
    Params.Strings = (
      'Database=dbsubscript'
      'Password=Adm2025!'
      'User_Name=root'
      'CharacterSet=utf8'
      'Server=localhost'
      'DriverID=MySQL')
    LoginPrompt = False
    Left = 32
    Top = 16
  end
  object cnnsql: TFDConnection
    Params.Strings = (
      'Database=dbsusbcript'
      'Password=ADMsubs25!'
      'User_Name=markeo_SQLLogin_1'
      'Server=dbsusbcript.mssql.somee.com'
      'DriverID=MSSQL')
    LoginPrompt = False
    Left = 128
    Top = 40
  end
  object cnnFB: TFDConnection
    Params.Strings = (
      
        'Database=192.168.0.4:D:\delphiApps\subscriptor\Win64\Debug\DB\DB' +
        'SUBS.FDB'
      'Password=masterkey'
      'User_Name=SYSDBA'
      'CharacterSet=UTF8'
      'Port=3050'
      'Protocol=TCPIP'
      'DriverID=FB')
    LoginPrompt = False
    Left = 56
    Top = 80
  end
end
