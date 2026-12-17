# @summary A short summary of the purpose of this class
#
# A description of what this class does
#
# @example
#   include cvemitigate::dirty_wrap
class cvemitigate::dirty_wrap {
  exec { 'fix_dirty_wrap' :
    command => 'modprobe -r bonding tls && touch /tmp/CVE-2026-145930',
    path    => '/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin',
    unless  => 'test -f /tmp/CVE-2026-145930',
  }
}
