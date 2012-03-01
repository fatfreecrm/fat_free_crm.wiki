## Localization Guidelines

* Create a Fat Free CRM fork by visiting the [Github project page](http://github.com/fatfreecrm/fat_free_crm) and clicking the `fork` button. 
This will fork (copy) the main repository to your github account.
Clone your forked repository to your computer by typing: 
<p><code>$ git clone git@github.com:{your-username}/fat_free_crm.git</code></p>

* Follow the [Fat Free CRM installation instructions](/Installation.html). 

Once you have it up and running take a look at locale files in <code>config/locales</code> directory. Each translation consists of two files: <code>{locale}.yml</code> containing Ruby on Rails message translations as maintained by "rails-i18n project":http://github.com/svenfuchs/rails-i18n, and  <code>{locale}_fat_free_crm.yml</code> file that stores all Fat Free CRM-specific messages; this is the one that requires translation.
<br>

* Start by copying US/English locale file, for example:<p><code>$ cp config/locale/en-US_fat_free_crm.yml config/locale/fi_fat_free_crm.yml</code></p>

* Change first two lines in your new <code>{locale}_fat_free_crm.yml</code> file to specify your locale and language names, then proceed with translating individual messages.
<br>

* To test your translation change *Language* option on *User's Profile* page. Fat Free CRM should reload the page with currently selected language. To change default language setting, add or edit the @:locale@ key in <code>config/settings.yml</code>, then restart your server.

* To commit your changes and push them to Github do the following:
<p><code>$ git status</code>
<code>$ git diff</code>
<code>$ git add .</code>
<code>$ git commit -a -m "Translated to {language}"</code>
<code>$ git push</code>
</p>

* Send a pull request to merge your translation into the master branch.
