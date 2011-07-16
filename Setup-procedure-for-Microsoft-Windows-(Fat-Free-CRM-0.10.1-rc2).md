_12-July-2011 v1.0 by Pinstripes_  

### Introduction

This procedure describes installation of Fat Free CRM 0.10.1-rc2 with MySQL storage on Microsoft Windows VMs and computers. I used stack installers to avoid many problems "new users" have setting up a Rails server. It works with Windows XP SP3, Vista SP2 and Windows 7. There are many things that could be done differently and/or better - I tried to find the most straightforward way for my colleagues to try out Fat Free CRM on Windows and if you are trying to do the same then this is for you.

### Disclaimer

This procedure is provided without any express or implied warranty and using it is entirely at your own risk. Installing any software on a computer can have unintended consequences.  You should back up your important files before trying this or any other installation. 

### Preconditions

Fresh installation of Microsoft Windows XP SP3, Vista SP2 or 7 **32-bit** (physical or VM)  
Single, working network connection with a **fixed IP address** that responds to ping  
512Mb RAM (XP VM),  768Mb (XP Physical), 1Gb (Vista, 7 VM), 1.5Gb (Vista, 7 Physical)  
2Gb of NTFS formatted free disk space  
User Account Control disabled on Vista and 7  
Anti-virus software disabled  
Any 3rd party firewall disabled during installation (Windows firewall is ok)  
Ability to use the Windows GUI and command prompt  
Ability to manually configure any firewall software in use

### Caution!

If you intend to deploy Fat Free CRM in a production environment there is more work involved to achieve an acceptable level of performance and security. The versions of software I used may not be the most recent and may have security issues that you should review. Installing the operating system, server stack, application and data on the same physical disk will not provide sufficient performance in production use. You should consider running the software and stack under a separate and limited user account to restrict file system and database access in the event of intrusion.

### Software to download before you begin

Fat Free CRM **0.10.1-rc2** from https://github.com/michaeldv/fat_free_crm/downloads  
**railsinstaller 1.2.0** from http://www.railsinstaller.org  
**xampp-win32-1.7.4-VC6-installer.exe** from http://www.apachefriends.org/en/xampp-windows.html  
**rubygems-1.8.5.zip** from http://rubygems.org/pages/download  
**mysql-5.5.8-win32.zip** from http://downloads.mysql.com/archives.php?p=mysql-5.5&v=5.5.8  

If you do not have a notepad app that can recognize different character sets (Windows Notepad is not really up to the task) then I suggest **Metapad 3.6** from http://liquidninja.com/metapad/download.html

### 1.0 Install XAMPP

1.1  double-click  xampp-win32-1.7.4-VC6-installer.exe  
1.2  wait for installer to verify, choose language, default installation folder  
1.3  on **XAMPP Options** screen, tick **Install MySQL as service**, then click Install, wait, click Finish  
1.4  wait for installation finished message, click OK, click No to the control panel question  
1.5  restart the vm/computer  
1.6  double-click  XAMPP Control Panel icon on desktop, check that MySql has "running" beside it  
1.7  click **[Start]** beside Apache, if windows firewall is enabled and gives a warning, click [UNBLOCK]  
1.8  open your browser and go to http://127.0.0.1 choose language  
1.9  click **Security** in left column, scroll down page that opens, click xamppsecurity.php link  
1.A  enter a MySQL root password and click **Password changing** then write it down  
1.B  go back to the XAMPP control panel (on taskbar or icon in the tray area)  
1.C  beside **MySql**, click [Stop], count to 5, then click [Start]  
1.D  go to http://127.0.0.1/phpmyadmin and login with username **root** and password from step 1.A  
1.E  if login is successful MySQL is running and you can click the green exit icon (top left corner of page)  
1.F  close browser and all windows and restart the vm/computer  

###2.0 Install railsinstaller###

2.1  double-click  railsinstaller-1.2.0.exe  then click [Next] to step through  
2.2  accept license, default folder, click **[Install]**, wait, then click **[Finish]**  
2.3  enter a name and email (user@host.org is ok).  When the command completes close the window  

###3.0 Install rubygems, rake and other libs###
  
**CMD** means type the command that follows then press Enter  

3.1  unzip rubygems-1.8.5.zip and copy the folder from the zip to C:\RailsInstaller The structure should then be **C:\RailsInstaller\rubygems-1.8.5** with subfolders bin, test, util and more  
3.2  go to RailsInstaller on the Start menu and click **Command Prompt with Ruby and Rails**  
3.3  **CMD** cd C:\railsinstaller\rubygems-1.8.5  
3.4  **CMD** ruby setup.rb  
3.5  **CMD** gem install --no-rdoc --no-ri rake -v 0.8.7  
3.6  **CMD** gem install --no-rdoc --no-ri rails3-generators  
3.7  when command is complete close the Command Prompt window

###4.0 Install mysql2 lib and libmysql.dll  
  
**CMD** means type the command that follows then press Enter  
  
4.1  unzip **mysql-5.5.8-win32.zip** go into the mysql-5.5.8-win32 folder and copy the subfolder **include** to C:\xampp\mysql  The structure should then be **C:\xampp\mysql\include** containing a large nuber of .h files  
4.2  go to RailsInstaller on the Start menu and click **Command Prompt with Ruby and Rails**  
4.3  **CMD** cd C:\railsinstaller\  
4.4  **CMD** subst X: C:\xampp\mysql  
4.5  **CMD** gem install --no-rdoc --no-ri mysql2 -v 0.2.7 -- with-mysql-dir=X: --with-mysql-lib=X:\bin --with-mysql-include=X:\include  
4.6  **CMD** gem update bundler  
4.7  when command is complete close the Command Prompt window  
4.8  using Windows Explorer, go to **C:\xampp\mysql\bin** and copy **libmysql.dll** to **C:\RailsInstaller\Ruby1.8.7\bin**  

###5.0 Install the Fat Free CRM application###

5.1  unzip **michaeldv-fat_free_crm-0.10.1-rc2-0-g37bc96e.zip** and copy the folder **michaeldv-fat_free_crm-37bc96e** to C:\RailsInstaller then right click and rename it to FFCRM  
5.2  the structure should then be **C:\RailsInstaller\FFCRM** containing lots of subfolders and files

###6.0 Edit configuration files###

6.1 at this point you will need to edit 3 different text files with a UNIX compatible editor. Windows notepad is NOT suitable. If you do not have a different editor please scroll up to **Software to download before you begin** and download metapad from the link, then unzip and run it. The files can be dragged and dropped straight in to metapad.  
6.2 in Windows Explorer go to **C:\railsinstaller\ffcrm\config** and open **database.mysql.yml** in your editor  
6.3 scroll down to the **production:** section  
6.4 type the MySQL password you wrote down in step 1.A beside password: leaving a space after the colon  
6.5 add a line under **socket: /tmp/mysql.sock** that says **host: 127.0.0.1**  
  
      production:  
        adapter: mysql2  
        encoding: utf8  
        database: crm_production  
        pool: 5  
        username: root  
        password: -your-pass-here-  
        socket: /tmp/mysql.sock  
        host: 127.0.0.1  
  
6.6 save the file  
6.7 in Windows Explorer go to **C:\railsinstaller\ffcrm\config** and rename **database.mysql.yml** to **database.yml**  
6.8 go to **C:\railsinstaller\ffcrm\lib\fat_free_crm** and open **permissions.rb** in your editor and change line 45 from: 

          scope :my, lambda { |options = {}|  
to  
  
          scope :my, lambda { |options|  
  
**delete everything between options and the vertical line including spaces**  
  
6.9 add a line underneath what you just changed that says:  
  
          options={} unless options  

**then save the file**  

6.A go to **C:\railsinstaller\ffcrm\config\environments** and open **production.rb** in your editor, scroll down and paste in the following code block just above **end**  

       config.action_mailer.perform_deliveries = true

       config.action_mailer.delivery_method = :smtp

       ActionMailer::Base.smtp_settings = { 
         :address => "smtp.gmail.com", 
         :enable_starttls_auto => true, 
         :port => 587, 
         :authentication => :plain, 
         :user_name => "user@domain.com", 
         :password => 'password' 
       }

       config.action_mailer.default_url_options = { :host => 'dev.mydomain.com' }  
  
then double check to make sure **end** is still the last line of the file and **save the file.**

###7.0 Configure the application and create a blank database  
  
**CMD** means type the command that follows then press Enter  
  
7.1  go to RailsInstaller on the Start menu and click **Command Prompt with Ruby and Rails**  
7.2  **CMD** cd C:\railsinstaller\ffcrm\config  
7.3  **CMD** bundle install  
7.4  this command takes about 5 minutes to complete and appears to hang several times  
7.5  **CMD** rake db:create RAILS_ENV=production  
7.6  **CMD** rake crm:setup RAILS_ENV=production  
7.7  enter the administrator username and password you want when asked (and write them down) then type yes (and press enter) to continue  

###8.0 Run Fat Free CRM

8.1  **CMD** rails server -e production  
8.2  wait for server start (can take 30 seconds) a timed server log will appear when it's ready  
8.3  the application is available on the local machine at http://127.0.0.1:3000  

###9.0 Open firewall for network access

9.1  the server listens on port 3000 so this must be opened at the firewall to allow access from the network  
9.2  on Windows Vista or 7 go to the Control Panel, then the **Network and Sharing Center**, then click Windows Firewall (bottom left) then **Change settings** (on the right). Go to step 9.4  
9.3  on Windows XP go to the Control Panel, then **Network and Internet Connections**, then click Windows Firewall at the bottom  
9.4  when the Windows Firewall Settings dialog box appears, click the Exceptions tab, then click [Add port] and use the following:  
  
              Name:        Rails
              Port number: 3000  
 
then click OK to the dialogs  
9.5  you can then type http://192.168.1.1:3000 (replace 192.168.1.1 with your own IP address) to access Fat Free CRM from any computer on your local subnet  

###10.0 Coming up in part 2 (when i have time or if someone else writes it first)  

10.1  how to launch the application as a windows service  
10.2  how to add a confirmation dialog when deleting leads  
10.3  how to harden the application for improved security  
  
  
_Developed by the Pinstripes Windows Server Lab, July 2011_  
    
  
_Sauces_  

Bundler 1.0.14 failure  
http://stackoverflow.com/questions/6213600/error-fatal-i-dont-handle-protocol-git-when-using-bundle-install  
  
Incompatible code in permissions.rb  
https://github.com/michaeldv/fat_free_crm/issues/50  
  
Long discussion on installing mysql2  
http://rorguide.blogspot.com/2011/03/installing-mysql2-gem-on-ruby-192-and.html  
  
Discussion on actionmailer error  
https://groups.google.com/forum/#!topic/fat-free-crm-users/xyNzc-PL-6g  
