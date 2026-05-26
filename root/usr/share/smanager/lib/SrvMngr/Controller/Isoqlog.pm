package SrvMngr::Controller::Isoqlog;

#----------------------------------------------------------------------
# heading     : Investigation
# description : Isoqlog
# navigation  : 7000 250
#----------------------------------------------------------------------
# name   : isoqlog,    method : get,   url : /isoqlog,     ctlact : Isoqlog#main
# routes : end

use strict;
use warnings;
use Mojo::Base 'Mojolicious::Controller';
use utf8;

use Locale::gettext;
use SrvMngr::I18N;
use SrvMngr qw(theme_list init_session ip_number_or_blank);

use Quota;
use esmith::ConfigDB::UTF8;
use esmith::AccountsDB::UTF8;

use esmith::util;
use File::Basename;
use File::Find;
use File::Path qw(make_path remove_tree);

use esmith::Backup;
use esmith::BackupHistoryDB;
use esmith::lockfile;

use constant DEBUG => $ENV{MOJO_SMANAGER_DEBUG} || 0;

my $cdb;
my $adb;

sub main {

    my $c = shift;
    $c->app->log->info($c->log_req);
    $cdb = esmith::ConfigDB::UTF8->open || die "Couldn't open config db";
    $adb = esmith::AccountsDB::UTF8->open || die "Couldn't open accounts db";
    my $host = $c->req->url->to_abs->host;
    my $url = "https://$host/isoqlog";
    $c->stash(url => $url );
    $c->render(template => 'isoqlog');

}


1;
