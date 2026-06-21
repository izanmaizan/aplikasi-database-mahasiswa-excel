function next = Status()
  next = 'menu';
  bg    = [0.94 0.94 0.94];
  white = [1 1 1];
  black = [0 0 0];
  xlfile = 'Database Mahasiswa MTI.xlsx';

  f = figure('Name','STATUS MAHASISWA','NumberTitle','off', ...
    'Position',[100 100 650 370],'Resize','off','MenuBar','none', ...
    'Color',bg,'CloseRequestFcn',@(s,e) cbHome(f));
  setappdata(f,'next','menu');

  uicontrol(f,'Style','text','String','STATUS MAHASISWA', ...
    'FontSize',14,'FontWeight','bold', ...
    'Position',[0 325 650 35],'HorizontalAlignment','center', ...
    'BackgroundColor',bg,'ForegroundColor',black);

  % Buat input NIM dan hasil DULU sebelum callback
  eNIMCari = uicontrol(f,'Style','edit','Position',[120 285 280 26], ...
    'BackgroundColor',[1 1 0.8],'ForegroundColor',black);

  labels = {'Nama','Jenis Kelamin','TTL','Alamat','Tahun Masuk','Bidang Minat'};
  ypos   = [245 210 175 140 105 70];
  eHasil = cell(1,6);
  for i = 1:6
    uicontrol(f,'Style','text','String',labels{i}, ...
      'Position',[20 ypos(i) 110 22],'HorizontalAlignment','left', ...
      'BackgroundColor',bg,'ForegroundColor',black);
    eHasil{i} = uicontrol(f,'Style','edit','Position',[140 ypos(i) 310 24], ...
      'BackgroundColor',white,'ForegroundColor',black,'Enable','inactive');
  end

  % Baru buat tombol — sekarang eNIMCari dan eHasil sudah ada
  uicontrol(f,'Style','pushbutton','String','Cari NIM', ...
    'Position',[20 283 90 28],'BackgroundColor',white,'ForegroundColor',black, ...
    'FontWeight','bold','Callback',@(s,e) cbCari(xlfile,eNIMCari,eHasil));

  uicontrol(f,'Style','pushbutton','String','Clear', ...
    'Position',[490 130 130 34],'BackgroundColor',white,'ForegroundColor',black, ...
    'Callback',@(s,e) cbClear(eNIMCari,eHasil));
  uicontrol(f,'Style','pushbutton','String','Home', ...
    'Position',[490 88 130 34],'BackgroundColor',white,'ForegroundColor',black, ...
    'Callback',@(s,e) cbHome(f));

  % Load database ke memori
  [~,json] = system(['python3 excel_read.py "' xlfile '" 2>/dev/null']);
  json = strtrim(json);
  if ~isempty(json) && ~strcmp(json,'[]')
    setappdata(f,'DB', jsondecode(json));
  else
    setappdata(f,'DB', {});
  end

  drawnow;
  uiwait(f);
  if ishandle(f), next = getappdata(f,'next'); close(f); end
end

function cbCari(xlfile,eNIMCari,eHasil)
  keyword = strtrim(get(eNIMCari,'String'));
  if isempty(keyword)
    warndlg('Masukkan NIM terlebih dahulu','Peringatan'); return;
  end

  [~,json] = system(['python3 excel_read.py "' xlfile '" 2>/dev/null']);
  json = strtrim(json);
  if isempty(json) || strcmp(json,'[]')
    warndlg('Database kosong','Peringatan'); return;
  end

  DB = jsondecode(json);
  found = false;
  for k = 1:numel(DB)
    nim_db = strtrim(num2str(DB{k}{2}));
    if strcmpi(nim_db, keyword)
      set(eHasil{1},'String', num2str(DB{k}{3}));
      set(eHasil{2},'String', num2str(DB{k}{4}));
      set(eHasil{3},'String', num2str(DB{k}{5}));
      set(eHasil{4},'String', num2str(DB{k}{6}));
      set(eHasil{5},'String', num2str(DB{k}{7}));
      set(eHasil{6},'String', num2str(DB{k}{8}));
      found = true;
      break;
    end
  end
  if ~found
    warndlg('NIM Mahasiswa Tidak Ditemukan','Peringatan');
    for i=1:6, set(eHasil{i},'String',''); end
  end
  drawnow;
end

function cbClear(eNIMCari,eHasil)
  set(eNIMCari,'String','');
  for i=1:6, set(eHasil{i},'String',''); end
  drawnow;
end

function cbHome(f)
  set(f,'Visible','off');
  setappdata(f,'next','menu');
  uiresume(f);
end
