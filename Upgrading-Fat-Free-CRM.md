If you are upgrading your version of Fat Free CRM it is helpful to use the following reference below to keep track of the changes that have occurred.

### Master (unreleased changes)
These changes are on the master branch and not yet released as a gem.
* Lots of code cleanup and changes


### 0.13.0 Upgrade Notes

This version addresses the following security vulnerability disclosures.
* CVE-2013-7222: Known Session Secret
* CVE-2013-7223: Lack of CSRF Protection
* CVE-2013-7224: Default to_json for models
* CVE-2013-7249: Default to_xml for models
* CVE-2013-7225: Multiple SQL Injections

The following work has also been completed.
* **IMPORTANT** settings.yml and locale files have all been converted from Syck to Psych format (you will need to convert your personal settings.yml file, if you have one.) Syck is no longer used. ```rake ffcrm:config:syck_to_psych``` will convert all yml files in config/ to the Psych format.
* All RJS templates have been replaced with js.erb equivalents and use of prototype_legacy_helper gem deprecated.
* Ruby 2 compatible and now recommended. Some parts of FFCRM perform 10%~25% faster on Ruby 2.0
* ```delivery_method``` has been removed from settings.yml as this had no effect. (Use standard Rails config/environment settings instead.)
* Updated ```ransack_ui``` and ransack for bug fixes and improved performance
* ```ajax-chosen``` gem is no longer used
* ```app/assets/images/tab_icons``` folder removed and Gentleface iconset replaced with FontAwesome
* Improved cacheability of some views - using jQuery timeago plugin to calculate time deltas ("3 minutes ago") in the browser
* Lots more bug fixes

### 0.12.1 Upgrade Notes

This version addresses the following security vulnerability disclosures.
* CVE-2013-7222: Known Session Secret
* CVE-2013-7223: Lack of CSRF Protection
* CVE-2013-7224: Default to_json for models
* CVE-2013-7249: Default to_xml for models
* CVE-2013-7225: Multiple SQL Injections

### Upgrading to 0.12.0

Pending documentation