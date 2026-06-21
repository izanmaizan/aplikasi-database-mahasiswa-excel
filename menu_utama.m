function next = menu_utama()
  next = 'quit';
  bg    = [0.94 0.94 0.94];
  white = [1 1 1];
  black = [0 0 0];

  f = figure('Name','DATABASE MAHASISWA S2 MTI','NumberTitle','off', ...
    'Position',[300 200 500 320],'Resize','off','MenuBar','none', ...
    'Color',bg,'CloseRequestFcn',@(s,e) navTo(f,'quit'));
  setappdata(f,'next','quit');

  uicontrol(f,'Style','text','String','DATABASE MAHASISWA S2 MTI', ...
    'FontSize',14,'FontWeight','bold', ...
    'Position',[0 255 500 45],'HorizontalAlignment','center', ...
    'BackgroundColor',bg,'ForegroundColor',black);

  btnW = 180; btnH = 55; gapX = 30; gapY = 20;
  startX = (500 - 2*btnW - gapX) / 2;
  labels = {'Registrasi','Database','Status','Keluar'};
  dests  = {'registrasi','database','status','quit'};
  pos = [ startX              180-btnH  ; ...
          startX+btnW+gapX   180-btnH  ; ...
          startX              180-btnH-gapY-btnH ; ...
          startX+btnW+gapX   180-btnH-gapY-btnH ];

  for i = 1:4
    dest = dests{i};
    uicontrol(f,'Style','pushbutton','String',labels{i}, ...
      'Position',[pos(i,1) pos(i,2) btnW btnH], ...
      'FontSize',12,'FontWeight','bold', ...
      'BackgroundColor',white,'ForegroundColor',black, ...
      'Callback',@(s,e) navTo(f,dest));
  end

  drawnow;
  uiwait(f);
  if ishandle(f), next = getappdata(f,'next'); close(f); end
end

function navTo(f,dest)
  set(f,'Visible','off');
  setappdata(f,'next',dest);
  uiresume(f);
end
