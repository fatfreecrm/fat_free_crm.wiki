## Localization Guidelines

endprologue.

* Create Fat Free CRM fork by going to "http://github.com/fatfreecrm/fat_free_crm":http://github.com/fatfreecrm/fat_free_crm and clicking *`fork`* button. This will fork the main repository and redirect to your fork page: %{color:green}http://github.com/&lt;your-username&gt;/fat_free_crm%. Notice "Your clone URL" link: %{color:green}git@github.com:&lt;your-username&gt;/fat_free_crm.git%. Use it to make a local clone of your fork: <p><code>$ git clone git@github.com:{your-username}/fat_free_crm.git</code></p>

* Create or edit <code>config/settings.yml</code>, and set <code>:per_user_locale</code> to true. Then follow Fat Free CRM "installation instructions":http://wiki.github.com/michaeldv/fat_free_crm/installation. Once you have it up and running take a look at locale files in <code>config/locales</code> directory. Each translation consists of two files: <code>{locale}.yml</code> containing Ruby on Rails message translations as maintained by "rails-i18n project":http://github.com/svenfuchs/rails-i18n, and  <code>{locale}_fat_free_crm.yml</code> file that stores all Fat Free CRM-specific messages; this is the one that requires translation.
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
