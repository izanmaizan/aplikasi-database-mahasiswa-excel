function next = Database()
  next = 'menu';
  bg    = [0.94 0.94 0.94];
  white = [1 1 1];
  black = [0 0 0];
  xlfile = 'Database Mahasiswa MTI.xlsx';

  f = figure('Name','DATABASE MAHASISWA','NumberTitle','off', ...
    'Position',[50 50 780 480],'Resize','off','MenuBar','none', ...
    'Color',bg,'CloseRequestFcn',@(s,e) cbHome(f));
  setappdata(f,'next','menu');

  uicontrol(f,'Style','text','String','DATABASE MAHASISWA', ...
    'FontSize',14,'FontWeight','bold', ...
    'Position',[0 435 780 35],'HorizontalAlignment','center', ...
    'BackgroundColor',bg,'ForegroundColor',black);

  colNames = {'NIM','Nama','Jenis Kelamin','TTL','Alamat','Tahun Masuk','Bidang Minat'};
  colW     = {90, 130, 100, 130, 120, 90, 110};
  tbl = uitable(f,'Position',[10 60 755 360], ...
    'ColumnName',colNames,'ColumnWidth',colW, ...
    'RowName',[],'Enable','on', ...
    'BackgroundColor',white,'ForegroundColor',black);

  uicontrol(f,'Style','pushbutton','String','Home', ...
    'Position',[650 15 100 34],'BackgroundColor',white,'ForegroundColor',black, ...
    'FontWeight','bold','Callback',@(s,e) cbHome(f));

  % Load dari Excel
  [~,json] = system(['python3 excel_read.py "' xlfile '" 2>/dev/null']);
  json = strtrim(json);
  if ~isempty(json) && ~strcmp(json,'[]')
    DB = jsondecode(json);
    % DB kolom: 1=No, 2=NIM, 3=Nama, 4=JK, 5=TTL, 6=Alamat, 7=Tahun, 8=Bidang
    n = size(DB,1);
    data = cell(n, 7);
    for k = 1:n
      data{k,1} = num2str(DB{k}{2});   % NIM
      data{k,2} = num2str(DB{k}{3});   % Nama
      data{k,3} = num2str(DB{k}{4});   % JK
      data{k,4} = num2str(DB{k}{5});   % TTL
      data{k,5} = num2str(DB{k}{6});   % Alamat
      data{k,6} = num2str(DB{k}{7});   % Tahun
      data{k,7} = num2str(DB{k}{8});   % Bidang
    end
    set(tbl,'Data',data,'RowName',arrayfun(@num2str,1:n,'UniformOutput',false));
  end

  drawnow;
  uiwait(f);
  if ishandle(f), next = getappdata(f,'next'); close(f); end
end

function cbHome(f)
  set(f,'Visible','off');
  setappdata(f,'next','menu');
  uiresume(f);
end
