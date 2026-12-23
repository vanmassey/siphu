;; Siphu GNU/Linux base system configuration.
;; Build: guix system build config/siphu.scm
;; Development configuration only. Adapt disk target and filesystem before use.

(use-modules (gnu)
             (gnu services networking)
             (gnu packages linux))

(operating-system
  (host-name "siphu")
  (timezone "Europe/London")
  (locale "en_GB.utf8")
  (keyboard-layout (keyboard-layout "gb"))
  (kernel linux-libre)
  ;; No firmware blobs are included in the base image.
  (firmware '())
  (bootloader
   (bootloader-configuration
    (bootloader grub-bootloader)
    (targets '("/dev/sda"))))
  (file-systems
   (cons (file-system
           (device (file-system-label "siphu-root"))
           (mount-point "/")
           (type "ext4"))
         %base-file-systems))
  (users
   (cons (user-account
           (name "siphu")
           (comment "Siphu Linux user")
           (group "users")
           (home-directory "/home/siphu")
           (supplementary-groups '("wheel" "netdev" "audio" "video")))
         %base-user-accounts))
  (packages %base-packages)
  (services
   (cons (service dhcp-client-service-type)
         %base-services)))
