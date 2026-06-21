function next = Registrasi()
  next = 'menu';
  bg    = [0.94 0.94 0.94];
  white = [1 1 1];
  black = [0 0 0];
  xlfile = 'Database Mahasiswa MTI.xlsx';

  f = figure('Name','REGISTRASI MAHASISWA','NumberTitle','off', ...
    'Position',[100 100 620 400],'Resize','off','MenuBar','none', ...
    'Color',bg,'CloseRequestFcn',@(s,e) cbHome(f));
  setappdata(f,'next','menu');

  uicontrol(f,'Style','text','String','REGISTRASI MAHASISWA', ...
    'FontSize',14,'FontWeight','bold', ...
    'Position',[0 355 620 35],'HorizontalAlignment','center', ...
    'BackgroundColor',bg,'ForegroundColor',black);

  lbW = 110; edX = 150; edW = 260;
  rows = {'NIM','Nama','TTL','Alamat','Tahun Masuk'};
  ypos = [300 265 195 160 125];
  edits = cell(1,5);
  for i = 1:5
    uicontrol(f,'Style','text','String',rows{i}, ...
      'Position',[30 ypos(i) lbW 22],'HorizontalAlignment','left', ...
      'BackgroundColor',bg,'ForegroundColor',black);
    edits{i} = uicontrol(f,'Style','edit', ...
      'Position',[edX ypos(i) edW 24], ...
      'BackgroundColor',white,'ForegroundColor',black);
  end
  eNIM=edits{1}; eNama=edits{2}; eTTL=edits{3}; eAlamat=edits{4}; eTahun=edits{5};

  uicontrol(f,'Style','text','String','*)','Position',[415 300 20 22], ...
    'ForegroundColor','red','BackgroundColor',bg);
  uicontrol(f,'Style','text','String','*)','Position',[415 265 20 22], ...
    'ForegroundColor','red','BackgroundColor',bg);

  uicontrol(f,'Style','text','String','Jenis Kelamin', ...
    'Position',[30 230 lbW 22],'HorizontalAlignment','left', ...
    'BackgroundColor',bg,'ForegroundColor',black);
  rbLaki  = uicontrol(f,'Style','radiobutton','String','Laki-laki', ...
    'Position',[edX 230 100 22],'Value',1,'BackgroundColor',bg,'ForegroundColor',black);
  rbPerem = uicontrol(f,'Style','radiobutton','String','Perempuan', ...
    'Position',[edX+108 230 100 22],'Value',0,'BackgroundColor',bg,'ForegroundColor',black);
  set(rbLaki, 'Callback',@(s,e) set(rbPerem,'Value',0));
  set(rbPerem,'Callback',@(s,e) set(rbLaki,'Value',0));

  uicontrol(f,'Style','text','String','Bidang Minat', ...
    'Position',[30 90 lbW 22],'HorizontalAlignment','left', ...
    'BackgroundColor',bg,'ForegroundColor',black);
  pmBidang = uicontrol(f,'Style','popupmenu', ...
    'String',{'Intelligent System','Data Sains'}, ...
    'Position',[edX 90 edW 24],'BackgroundColor',white,'ForegroundColor',black);

  uicontrol(f,'Style','text','String','Keterangan: *) Harus diisi', ...
    'Position',[30 55 250 18],'ForegroundColor','red', ...
    'HorizontalAlignment','left','BackgroundColor',bg);

  uicontrol(f,'Style','pushbutton','String','Daftar', ...
    'Position',[460 200 130 34],'BackgroundColor',white,'ForegroundColor',black, ...
    'FontWeight','bold', ...
    'Callback',@(s,e) cbDaftar(xlfile,eNIM,eNama,rbLaki,eTTL,eAlamat,eTahun,pmBidang));
  uicontrol(f,'Style','pushbutton','String','Clear', ...
    'Position',[460 158 130 34],'BackgroundColor',white,'ForegroundColor',black, ...
    'Callback',@(s,e) cbClear(eNIM,eNama,eTTL,eAlamat,eTahun,rbLaki,rbPerem,pmBidang));
  uicontrol(f,'Style','pushbutton','String','Home', ...
    'Position',[460 116 130 34],'BackgroundColor',white,'ForegroundColor',black, ...
    'Callback',@(s,e) cbHome(f));

  drawnow;
  uiwait(f);
  if ishandle(f), next = getappdata(f,'next'); close(f); end
end

function cbDaftar(xlfile,eNIM,eNama,rbLaki,eTTL,eAlamat,eTahun,pmBidang)
  nim    = strtrim(get(eNIM,'String'));
  nama   = strtrim(get(eNama,'String'));
  ttl    = strtrim(get(eTTL,'String'));
  alamat = strtrim(get(eAlamat,'String'));
  tahun  = strtrim(get(eTahun,'String'));
  bidangList = {'Intelligent System','Data Sains'};
  bidang = bidangList{get(pmBidang,'Value')};
  jk = 'Perempuan';
  if get(rbLaki,'Value') == 1, jk = 'Laki-laki'; end

  if isempty(nim),  errordlg('NIM tidak boleh kosong!','Peringatan');  return; end
  if isempty(nama), errordlg('Nama tidak boleh kosong!','Peringatan'); return; end

  % Hitung No baru dari jumlah data yang sudah ada
  [~, json] = system(['python3 excel_read.py "' xlfile '" 2>/dev/null']);
  json = strtrim(json);
  if isempty(json) || strcmp(json,'[]')
    no = 1;
  else
    DB = jsondecode(json);
    no = numel(DB) + 1;
  end

  cmd = sprintf('python3 excel_write.py "%s" %d "%s" "%s" "%s" "%s" "%s" "%s" "%s"', ...
    xlfile, no, nim, nama, jk, ttl, alamat, tahun, bidang);
  [status,~] = system(cmd);

  if status == 0
    msgbox(['Data No.' num2str(no) ' (' nama ') berhasil disimpan ke Excel!'],'Sukses');
  else
    errordlg('Gagal menyimpan data ke Excel!','Error');
  end
end

function cbClear(eNIM,eNama,eTTL,eAlamat,eTahun,rbLaki,rbPerem,pmBidang)
  set(eNIM,'String',''); set(eNama,'String','');
  set(eTTL,'String',''); set(eAlamat,'String',''); set(eTahun,'String','');
  set(rbLaki,'Value',1); set(rbPerem,'Value',0); set(pmBidang,'Value',1);
end

function cbHome(f)
  set(f,'Visible','off');
  setappdata(f,'next','menu');
  uiresume(f);
end
