/**
  Controlled vocabulary for `meta.categories` (EEP 0051).

  Categories describe what end-user software is *for*. Each attribute is a
  category record; the attribute name is injected as `shortName` so it
  survives JSON serialization.

  Record fields:
  - `name`: human-readable display name
  - `description`: one sentence, phrased so it works as a yes/no membership test
  - `parent`: `shortName` of the parent category, or `null` for top-level
  - `xdg`: freedesktop.org menu-spec category name, or `null` if Ekala-only
  - `deprecated`, `replacedBy`: for renaming or retiring a category

  Usage:

  ```nix
  meta.categories = with lib.categories; [ audio player ];
  ```

  This attribute set contains only category records. Helpers live in
  `lib.meta` (`expandCategories`, `categoriesToXdg`, `categoryFromXdg`).

  Freedesktop-derived names are the lowerCamelCase form of the freedesktop
  name with a leading acronym lowercased (`IRCClient` -> `ircClient`);
  `2DGraphics` and `3DGraphics` become `graphics2D` and `graphics3D`.

  Adding a category requires a membership-test description, at least five
  existing packages that belong in it, an argument that it does not overlap an
  existing category, and the `xdg` mapping when one exists.
*/
{ lib }:
let
  mkCategory =
    shortName:
    {
      name,
      description,
      parent ? null,
      xdg ? null,
      deprecated ? false,
      replacedBy ? null,
    }:
    {
      inherit
        shortName
        name
        description
        parent
        xdg
        deprecated
        replacedBy
        ;
    };
in
lib.mapAttrs mkCategory {

  ### audioVideo

  audioVideo = {
    name = "Audio & Video";
    description = "Software for creating, playing or managing audio or video.";
    xdg = "AudioVideo";
  };

  audio = {
    name = "Audio";
    description = "Software primarily for working with sound or music.";
    parent = "audioVideo";
    xdg = "Audio";
  };

  midi = {
    name = "MIDI";
    description = "Software for creating, editing or routing MIDI data.";
    parent = "audio";
    xdg = "Midi";
  };

  mixer = {
    name = "Mixer";
    description = "Software for adjusting and combining audio levels and channels.";
    parent = "audio";
    xdg = "Mixer";
  };

  sequencer = {
    name = "Sequencer";
    description = "Software for arranging and sequencing music or audio events over time.";
    parent = "audio";
    xdg = "Sequencer";
  };

  tuner = {
    name = "Tuner";
    description = "Software for tuning musical instruments.";
    parent = "audio";
    xdg = "Tuner";
  };

  video = {
    name = "Video";
    description = "Software primarily for working with video.";
    parent = "audioVideo";
    xdg = "Video";
  };

  tv = {
    name = "TV";
    description = "Software for watching or recording television broadcasts or streams.";
    parent = "video";
    xdg = "TV";
  };

  audioVideoEditing = {
    name = "Audio & Video Editing";
    description = "Software for editing audio or video recordings.";
    parent = "audioVideo";
    xdg = "AudioVideoEditing";
  };

  player = {
    name = "Player";
    description = "Software for playing audio or video media.";
    parent = "audioVideo";
    xdg = "Player";
  };

  recorder = {
    name = "Recorder";
    description = "Software for recording audio, video or the screen.";
    parent = "audioVideo";
    xdg = "Recorder";
  };

  discBurning = {
    name = "Disc Burning";
    description = "Software for writing data or media to optical discs.";
    parent = "audioVideo";
    xdg = "DiscBurning";
  };

  music = {
    name = "Music";
    description = "Software for composing, notating, learning or managing music.";
    parent = "audioVideo";
    xdg = "Music";
  };

  ### development

  development = {
    name = "Development";
    description = "Software for writing, building, testing or maintaining software.";
    xdg = "Development";
  };

  building = {
    name = "Build Tool";
    description = "Software for building or packaging other software from source.";
    parent = "development";
    xdg = "Building";
  };

  debugger = {
    name = "Debugger";
    description = "Software for inspecting and controlling running programs to find bugs.";
    parent = "development";
    xdg = "Debugger";
  };

  ide = {
    name = "IDE";
    description = "Integrated development environments combining editing, building and debugging.";
    parent = "development";
    xdg = "IDE";
  };

  guiDesigner = {
    name = "GUI Designer";
    description = "Software for visually designing graphical user interfaces.";
    parent = "development";
    xdg = "GUIDesigner";
  };

  profiling = {
    name = "Profiling";
    description = "Software for measuring the performance or resource usage of programs.";
    parent = "development";
    xdg = "Profiling";
  };

  revisionControl = {
    name = "Version Control";
    description = "Software for tracking and managing changes to source code or files.";
    parent = "development";
    xdg = "RevisionControl";
  };

  translation = {
    name = "Translation";
    description = "Software for translating or localizing software.";
    parent = "development";
    xdg = "Translation";
  };

  database = {
    name = "Database Tool";
    description = "Software for designing, querying or administering databases.";
    parent = "development";
    xdg = "Database";
  };

  webDevelopment = {
    name = "Web Development";
    description = "Software primarily for developing websites or web applications.";
    parent = "development";
    xdg = "WebDevelopment";
  };

  documentation = {
    name = "Documentation";
    description = "Software for writing, generating or browsing technical documentation.";
    parent = "development";
    xdg = "Documentation";
  };

  compiler = {
    name = "Compiler";
    description = "Software that translates source code into another language or machine code.";
    parent = "development";
  };

  interpreter = {
    name = "Interpreter";
    description = "Software that directly executes programs written in a programming language.";
    parent = "development";
  };

  languageServer = {
    name = "Language Server";
    description = "Software implementing the Language Server Protocol or similar editor tooling for a language.";
    parent = "development";
  };

  linter = {
    name = "Linter & Formatter";
    description = "Software for statically checking or formatting source code.";
    parent = "development";
  };

  ### education

  education = {
    name = "Education";
    description = "Software for teaching or learning.";
    xdg = "Education";
  };

  art = {
    name = "Art";
    description = "Educational software about art.";
    parent = "education";
    xdg = "Art";
  };

  construction = {
    name = "Construction";
    description = "Educational software about construction or building things.";
    parent = "education";
    xdg = "Construction";
  };

  languages = {
    name = "Languages";
    description = "Software for learning natural languages.";
    parent = "education";
    xdg = "Languages";
  };

  economy = {
    name = "Economy";
    description = "Educational or scientific software about economics.";
    parent = "education";
    xdg = "Economy";
  };

  geography = {
    name = "Geography";
    description = "Educational software about geography.";
    parent = "education";
    xdg = "Geography";
  };

  history = {
    name = "History";
    description = "Educational software about history.";
    parent = "education";
    xdg = "History";
  };

  humanities = {
    name = "Humanities";
    description = "Educational software about the humanities, such as philosophy.";
    parent = "education";
    xdg = "Humanities";
  };

  literature = {
    name = "Literature";
    description = "Software for reading, studying or writing literature.";
    parent = "education";
    xdg = "Literature";
  };

  spirituality = {
    name = "Spirituality";
    description = "Software about religion or spirituality.";
    parent = "education";
    xdg = "Spirituality";
  };

  sports = {
    name = "Sports";
    description = "Non-game software about sports, such as statistics or training.";
    parent = "education";
    xdg = "Sports";
  };

  ### game

  game = {
    name = "Games";
    description = "Games and software for playing them.";
    xdg = "Game";
  };

  actionGame = {
    name = "Action";
    description = "Games that primarily test reflexes and coordination.";
    parent = "game";
    xdg = "ActionGame";
  };

  adventureGame = {
    name = "Adventure";
    description = "Games driven by exploration, story and puzzle solving.";
    parent = "game";
    xdg = "AdventureGame";
  };

  arcadeGame = {
    name = "Arcade";
    description = "Games in the style of arcade machines.";
    parent = "game";
    xdg = "ArcadeGame";
  };

  boardGame = {
    name = "Board";
    description = "Games implementing board games, such as chess or go.";
    parent = "game";
    xdg = "BoardGame";
  };

  blocksGame = {
    name = "Falling Blocks";
    description = "Games built around falling or matching blocks.";
    parent = "game";
    xdg = "BlocksGame";
  };

  cardGame = {
    name = "Card";
    description = "Games implementing card games, such as solitaire or poker.";
    parent = "game";
    xdg = "CardGame";
  };

  kidsGame = {
    name = "Kids";
    description = "Games designed primarily for children.";
    parent = "game";
    xdg = "KidsGame";
  };

  logicGame = {
    name = "Logic";
    description = "Games built around logic puzzles.";
    parent = "game";
    xdg = "LogicGame";
  };

  rolePlaying = {
    name = "Role Playing";
    description = "Role-playing games, including roguelikes.";
    parent = "game";
    xdg = "RolePlaying";
  };

  shooter = {
    name = "Shooter";
    description = "Games centred on shooting, such as first-person shooters.";
    parent = "game";
    xdg = "Shooter";
  };

  simulation = {
    name = "Simulation";
    description = "Games that simulate real-world activities or systems.";
    parent = "game";
    xdg = "Simulation";
  };

  sportsGame = {
    name = "Sports Game";
    description = "Games that simulate sports.";
    parent = "game";
    xdg = "SportsGame";
  };

  strategyGame = {
    name = "Strategy";
    description = "Games centred on planning and strategic decision making.";
    parent = "game";
    xdg = "StrategyGame";
  };

  emulator = {
    name = "Emulator";
    description = "Software that emulates game consoles, arcade machines or other computers.";
    parent = "game";
    xdg = "Emulator";
  };

  launcherStore = {
    name = "Launcher & Store";
    description = "Software for buying, installing or launching games.";
    parent = "game";
    xdg = "LauncherStore";
  };

  gameTool = {
    name = "Game Tool";
    description = "Software that supports playing games, such as mod managers or level editors.";
    parent = "game";
    xdg = "GameTool";
  };

  amusement = {
    name = "Amusement";
    description = "Software made purely for fun that is not otherwise a game.";
    parent = "game";
    xdg = "Amusement";
  };

  ### graphics

  graphics = {
    name = "Graphics";
    description = "Software for creating, editing or viewing images.";
    xdg = "Graphics";
  };

  graphics2D = {
    name = "2D Graphics";
    description = "Software for creating or editing two-dimensional images.";
    parent = "graphics";
    xdg = "2DGraphics";
  };

  vectorGraphics = {
    name = "Vector Graphics";
    description = "Software for creating or editing vector images.";
    parent = "graphics2D";
    xdg = "VectorGraphics";
  };

  rasterGraphics = {
    name = "Raster Graphics";
    description = "Software for creating or editing raster (bitmap) images.";
    parent = "graphics2D";
    xdg = "RasterGraphics";
  };

  graphics3D = {
    name = "3D Graphics";
    description = "Software for modelling, rendering or animating 3D graphics.";
    parent = "graphics";
    xdg = "3DGraphics";
  };

  scanning = {
    name = "Scanning";
    description = "Software for acquiring images from scanners or cameras.";
    parent = "graphics";
    xdg = "Scanning";
  };

  ocr = {
    name = "OCR";
    description = "Software for recognizing text in images.";
    parent = "scanning";
    xdg = "OCR";
  };

  photography = {
    name = "Photography";
    description = "Software for managing, processing or editing photographs.";
    parent = "graphics";
    xdg = "Photography";
  };

  publishing = {
    name = "Publishing";
    description = "Software for desktop publishing or typesetting documents.";
    parent = "graphics";
    xdg = "Publishing";
  };

  viewer = {
    name = "Viewer";
    description = "Software primarily for viewing images or documents.";
    parent = "graphics";
    xdg = "Viewer";
  };

  ### healthFitness

  healthFitness = {
    name = "Health & Fitness";
    description = "Software for tracking or improving personal health and fitness.";
    xdg = "HealthFitness";
  };

  exercise = {
    name = "Exercise";
    description = "Software for planning or tracking physical exercise.";
    parent = "healthFitness";
    xdg = "Exercise";
  };

  medication = {
    name = "Medication";
    description = "Software for tracking medication or reminding users to take it.";
    parent = "healthFitness";
    xdg = "Medication";
  };

  mindfulness = {
    name = "Mindfulness";
    description = "Software for meditation, mindfulness or mental wellbeing.";
    parent = "healthFitness";
    xdg = "Mindfulness";
  };

  nutrition = {
    name = "Nutrition";
    description = "Software for tracking diet or nutrition.";
    parent = "healthFitness";
    xdg = "Nutrition";
  };

  careProvider = {
    name = "Care Provider";
    description = "Software for communicating with or managing health care providers.";
    parent = "healthFitness";
    xdg = "CareProvider";
  };

  sleep = {
    name = "Sleep";
    description = "Software for tracking or improving sleep.";
    parent = "healthFitness";
    xdg = "Sleep";
  };

  ### network

  network = {
    name = "Network";
    description = "Software for communicating over or accessing a network.";
    xdg = "Network";
  };

  webBrowser = {
    name = "Web Browser";
    description = "Software whose primary purpose is browsing the World Wide Web.";
    parent = "network";
    xdg = "WebBrowser";
  };

  email = {
    name = "Email";
    description = "Software for reading, writing or sending email.";
    parent = "network";
    xdg = "Email";
  };

  chat = {
    name = "Chat";
    description = "Software for real-time text conversation in groups or channels.";
    parent = "network";
    xdg = "Chat";
  };

  instantMessaging = {
    name = "Instant Messaging";
    description = "Software for direct real-time messaging between users.";
    parent = "network";
    xdg = "InstantMessaging";
  };

  ircClient = {
    name = "IRC Client";
    description = "Clients for Internet Relay Chat.";
    parent = "network";
    xdg = "IRCClient";
  };

  feed = {
    name = "Feed Reader";
    description = "Software for subscribing to and reading RSS or Atom feeds.";
    parent = "network";
    xdg = "Feed";
  };

  news = {
    name = "News";
    description = "Software for reading news, including Usenet readers.";
    parent = "network";
    xdg = "News";
  };

  fileTransfer = {
    name = "File Transfer";
    description = "Software for transferring or synchronizing files over a network.";
    parent = "network";
    xdg = "FileTransfer";
  };

  p2p = {
    name = "Peer-to-Peer";
    description = "Software for peer-to-peer networking or file sharing.";
    parent = "network";
    xdg = "P2P";
  };

  remoteAccess = {
    name = "Remote Access";
    description = "Software for accessing or controlling another computer remotely.";
    parent = "network";
    xdg = "RemoteAccess";
  };

  telephony = {
    name = "Telephony";
    description = "Software for making voice calls.";
    parent = "network";
    xdg = "Telephony";
  };

  videoConference = {
    name = "Video Conference";
    description = "Software for video calls or video conferencing.";
    parent = "network";
    xdg = "VideoConference";
  };

  dialup = {
    name = "Dial-up";
    description = "Software for dial-up or modem connections.";
    parent = "network";
    xdg = "Dialup";
  };

  hamRadio = {
    name = "Ham Radio";
    description = "Software for amateur radio operation.";
    parent = "network";
    xdg = "HamRadio";
  };

  vpn = {
    name = "VPN";
    description = "Software for creating or connecting to virtual private networks.";
    parent = "network";
  };

  networkTools = {
    name = "Network Tools";
    description = "Software for diagnosing, monitoring or scanning networks.";
    parent = "network";
  };

  ### office

  office = {
    name = "Office";
    description = "Software for productivity, documents and personal organization.";
    xdg = "Office";
  };

  calendar = {
    name = "Calendar";
    description = "Software for managing calendars and appointments.";
    parent = "office";
    xdg = "Calendar";
  };

  contactManagement = {
    name = "Contacts";
    description = "Software for managing address books and contacts.";
    parent = "office";
    xdg = "ContactManagement";
  };

  chart = {
    name = "Chart";
    description = "Software for creating charts from data.";
    parent = "office";
    xdg = "Chart";
  };

  finance = {
    name = "Finance";
    description = "Software for managing money, accounting or investments.";
    parent = "office";
    xdg = "Finance";
  };

  flowChart = {
    name = "Diagram";
    description = "Software for drawing flowcharts and diagrams.";
    parent = "office";
    xdg = "FlowChart";
  };

  pda = {
    name = "PDA";
    description = "Software for synchronizing or managing personal digital assistants.";
    parent = "office";
    xdg = "PDA";
  };

  presentation = {
    name = "Presentation";
    description = "Software for creating or giving slide presentations.";
    parent = "office";
    xdg = "Presentation";
  };

  spreadsheet = {
    name = "Spreadsheet";
    description = "Spreadsheet software.";
    parent = "office";
    xdg = "Spreadsheet";
  };

  wordProcessor = {
    name = "Word Processor";
    description = "Software for writing and formatting documents.";
    parent = "office";
    xdg = "WordProcessor";
  };

  dictionary = {
    name = "Dictionary";
    description = "Dictionaries, thesauri and software for looking up words.";
    parent = "office";
    xdg = "Dictionary";
  };

  projectManagement = {
    name = "Project Management";
    description = "Software for planning projects or tracking tasks.";
    parent = "office";
    xdg = "ProjectManagement";
  };

  ### science

  science = {
    name = "Science";
    description = "Software for scientific research, computation or engineering.";
    xdg = "Science";
  };

  artificialIntelligence = {
    name = "Artificial Intelligence";
    description = "Software for building, training or running artificial intelligence or machine learning models.";
    parent = "science";
    xdg = "ArtificialIntelligence";
  };

  astronomy = {
    name = "Astronomy";
    description = "Software for astronomy, such as planetariums or telescope control.";
    parent = "science";
    xdg = "Astronomy";
  };

  biology = {
    name = "Biology";
    description = "Software for biology or bioinformatics.";
    parent = "science";
    xdg = "Biology";
  };

  chemistry = {
    name = "Chemistry";
    description = "Software for chemistry or molecular modelling.";
    parent = "science";
    xdg = "Chemistry";
  };

  computerScience = {
    name = "Computer Science";
    description = "Software for computer science research, such as theorem provers or model checkers.";
    parent = "science";
    xdg = "ComputerScience";
  };

  parallelComputing = {
    name = "Parallel Computing";
    description = "Software for parallel or distributed scientific computation.";
    parent = "computerScience";
    xdg = "ParallelComputing";
  };

  dataVisualization = {
    name = "Data Visualization";
    description = "Software for visualizing scientific or statistical data.";
    parent = "science";
    xdg = "DataVisualization";
  };

  electricity = {
    name = "Electricity";
    description = "Software for electrical engineering or circuit simulation.";
    parent = "science";
    xdg = "Electricity";
  };

  electronics = {
    name = "Electronics";
    description = "Software for designing electronics, such as schematic or PCB editors.";
    parent = "science";
    xdg = "Electronics";
  };

  engineering = {
    name = "Engineering";
    description = "Software for engineering, such as CAD or CAM.";
    parent = "science";
    xdg = "Engineering";
  };

  geology = {
    name = "Geology";
    description = "Software for geology.";
    parent = "science";
    xdg = "Geology";
  };

  geoscience = {
    name = "Geoscience";
    description = "Software for earth sciences, such as GIS or climate modelling.";
    parent = "science";
    xdg = "Geoscience";
  };

  imageProcessing = {
    name = "Image Processing";
    description = "Software for scientific image analysis.";
    parent = "science";
    xdg = "ImageProcessing";
  };

  math = {
    name = "Mathematics";
    description = "Software for mathematics, such as computer algebra systems.";
    parent = "science";
    xdg = "Math";
  };

  numericalAnalysis = {
    name = "Numerical Analysis";
    description = "Software for numerical computation or analysis.";
    parent = "math";
    xdg = "NumericalAnalysis";
  };

  medicalSoftware = {
    name = "Medical";
    description = "Software for medical research or clinical use.";
    parent = "science";
    xdg = "MedicalSoftware";
  };

  physics = {
    name = "Physics";
    description = "Software for physics.";
    parent = "science";
    xdg = "Physics";
  };

  robotics = {
    name = "Robotics";
    description = "Software for designing, simulating or controlling robots.";
    parent = "science";
    xdg = "Robotics";
  };

  ### settings

  settings = {
    name = "Settings";
    description = "Software for configuring the desktop or hardware.";
    xdg = "Settings";
  };

  desktopSettings = {
    name = "Desktop Settings";
    description = "Software for configuring the desktop environment or its appearance.";
    parent = "settings";
    xdg = "DesktopSettings";
  };

  hardwareSettings = {
    name = "Hardware Settings";
    description = "Software for configuring hardware devices.";
    parent = "settings";
    xdg = "HardwareSettings";
  };

  printing = {
    name = "Printing";
    description = "Software for configuring or managing printers.";
    parent = "hardwareSettings";
    xdg = "Printing";
  };

  ### system

  system = {
    name = "System";
    description = "Software for administering or monitoring the operating system.";
    xdg = "System";
  };

  terminalEmulator = {
    name = "Terminal Emulator";
    description = "Software that provides a terminal for command-line programs.";
    parent = "system";
    xdg = "TerminalEmulator";
  };

  filesystem = {
    name = "Filesystem";
    description = "Software for creating, mounting or repairing filesystems.";
    parent = "system";
    xdg = "Filesystem";
  };

  monitor = {
    name = "System Monitor";
    description = "Software for monitoring system resources, processes or logs.";
    parent = "system";
    xdg = "Monitor";
  };

  packageManager = {
    name = "Package Manager";
    description = "Software for installing and managing software packages.";
    parent = "system";
    xdg = "PackageManager";
  };

  security = {
    name = "Security";
    description = "Software for securing systems or testing their security.";
    parent = "system";
    xdg = "Security";
  };

  passwordManager = {
    name = "Password Manager";
    description = "Software for storing and managing passwords or other secrets.";
    parent = "security";
  };

  cryptography = {
    name = "Cryptography";
    description = "Software for encrypting, signing or verifying data.";
    parent = "security";
  };

  commandShell = {
    name = "Command Shell";
    description = "Interactive command-line shells.";
    parent = "system";
  };

  virtualization = {
    name = "Virtualization";
    description = "Software for running or managing virtual machines or containers.";
    parent = "system";
  };

  infrastructure = {
    name = "Infrastructure";
    description = "Software for provisioning, deploying or orchestrating infrastructure.";
    parent = "system";
  };

  ### utility

  utility = {
    name = "Utilities";
    description = "Small general-purpose tools for everyday tasks.";
    xdg = "Utility";
  };

  textEditor = {
    name = "Text Editor";
    description = "Software for editing plain text or source code.";
    parent = "utility";
    xdg = "TextEditor";
  };

  textTools = {
    name = "Text Tools";
    description = "Software for processing, searching or transforming text.";
    parent = "utility";
    xdg = "TextTools";
  };

  archiving = {
    name = "Archiving";
    description = "Software for creating or extracting archives or backups.";
    parent = "utility";
    xdg = "Archiving";
  };

  compression = {
    name = "Compression";
    description = "Software for compressing or decompressing data.";
    parent = "archiving";
    xdg = "Compression";
  };

  calculator = {
    name = "Calculator";
    description = "Calculator software.";
    parent = "utility";
    xdg = "Calculator";
  };

  clock = {
    name = "Clock";
    description = "Software for showing the time, timers or alarms.";
    parent = "utility";
    xdg = "Clock";
  };

  fileTools = {
    name = "File Tools";
    description = "Software for finding, comparing or otherwise operating on files.";
    parent = "utility";
    xdg = "FileTools";
  };

  fileManager = {
    name = "File Manager";
    description = "Software for browsing and managing files and directories.";
    parent = "fileTools";
    xdg = "FileManager";
  };

  accessibility = {
    name = "Accessibility";
    description = "Software that makes computers usable by people with disabilities.";
    parent = "utility";
    xdg = "Accessibility";
  };

  maps = {
    name = "Maps";
    description = "Software for viewing maps or navigating.";
    parent = "utility";
    xdg = "Maps";
  };

  telephonyTools = {
    name = "Telephony Tools";
    description = "Utilities for working with telephony, such as modem or phone management.";
    parent = "utility";
    xdg = "TelephonyTools";
  };

  ### server

  server = {
    name = "Servers";
    description = "Long-running services that serve requests to other programs or users.";
  };

  webServer = {
    name = "Web Server";
    description = "Servers that serve HTTP requests.";
    parent = "server";
  };

  proxyServer = {
    name = "Proxy Server";
    description = "Servers that forward, cache or load-balance requests to other servers.";
    parent = "server";
  };

  databaseServer = {
    name = "Database Server";
    description = "Servers that store data and answer queries over a network or socket.";
    parent = "server";
  };

  mailServer = {
    name = "Mail Server";
    description = "Servers that send, receive or store email.";
    parent = "server";
  };

  dnsServer = {
    name = "DNS Server";
    description = "Servers that answer or resolve DNS queries.";
    parent = "server";
  };

  fileServer = {
    name = "File Server";
    description = "Servers that share files over a network.";
    parent = "server";
  };

  mediaServer = {
    name = "Media Server";
    description = "Servers that stream audio or video to clients.";
    parent = "server";
  };

  gameServer = {
    name = "Game Server";
    description = "Servers that host multiplayer games.";
    parent = "server";
  };
}
