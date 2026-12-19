Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672220;
	b=b9bRULYBy9IdpASGSKGZlzfXur6l/VOC4z3UWj3xXNdxMJrFIHALXfZCu6dbwU4yZiLy
	 lV/PV1xVGRZgWw1sVcq0J5J7la+lwdvG0TeZ+PSKfPdRfDdEAWBqoU+WFtyHX3J+fUOKB
	 sFACSav6Ppd8SFJxLvATgVVvQIQuTjMyoE56M+lyxaXiXO/0IP2zlryNm+eBa7useIQ4u
	 wr93FqJV6ckv9VzAeW3ZilusNejsmT0dupNCZZSc/6ftF41kPy7FU4AdP5BWOsKjOe5kW
	 PCsFNtiMtc8YY7TChjkiwDjyqi7Pvx4uHE1Vecg92DaqucLHvbSwAlI9bcRx1H6pVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4LoACDk9gos0X5sKF9x6RqtAtKBM0fdTGmTuDf/X8+Y=;
	b=E8RYCEp8ntccmd20PoOkY6kZdvdnIuAuORyTYwG9U4QIVA7LbgLGuibyDbr083vnnxGK
	 rekRC/pBXFOyUGrHxyEb5o4zKyYJ/N4FLq6qkNXKzNHCmh87CtZ9AgqEApBwbY9MhCdJx
	 iek54Gn3aHgcWpvMW1B6oPaLoZQ2sEdgQcft5/3JVZ41dhMc72s5nSDrycW3DdbdMQe6y
	 /RHYY5GC2zVxM0r8/o3Ed+43cBBaJacXqE7qp5zMHDfwOg80xqt7PlOl95Vi3TN7DXfVW
	 IeWhjWP1qtGQlp65cUm20XFrrF8cu+1FON0ptJX6IEtSx3ekPwXiKQVSpOOHFxX6oSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z6AB4A/j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8E3606A32F
	for <linux-ide@vger.kernel.org>; Sat, 19 Dec 2026 09:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6AB4A/j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C89C1F000D9;
	Sat, 19 Dec 2026 09:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797672220;
	bh=4LoACDk9gos0X5sKF9x6RqtAtKBM0fdTGmTuDf/X8+Y=;
	h=From:To:Cc:Subject:Date;
	b=Z6AB4A/jKIfSa1zsMkrEjOHKYjOSQJzjJrrj0DG6V7Js8GZt/f85NzvvX7bzWE85q
	 dAlAP8CQ7BFDSR0z3DbE6XK584L/Ju52bvs5fxPwcaFBLxQ3QakwvEXmmjH78QP9rN
	 aXHzA258MYk57IgZbETgd2KXAXgAsNapRIE0Fdu4tShOmqTy2ZtSDzgLxeDZH/3Fxv
	 3eLY2jt5+zONGycuDVJweFi8CcmsLQNbb0diy+GZ9rChI2qkIaz4bu4VM/EQeSvt+m
	 0b3cB9TIg7E0ElX+u3dyrAYjGeBPE0z+dnbg/i904iLtJIvddYDFKAOfCbqJJzTShx
	 RXOPKpduOB0Og==
From: Damien Le Moal <dlemoal@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	linux-ide@vger.kernel.org
Cc: Niklas Cassel <cassel@kernel.org>
Subject: [GIT PULL] ata changes for 7.5-rc1
Date: Sat, 19 Dec 2026 18:23:38 +0900
Message-ID: <20261219092338.145346-1-dlemoal@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Linus,

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/libata/linux tags/ata-7.5-rc1

for you to fetch changes up to 83264369f1ff6e6ae52d2fe3e9dda6d34a003b5d:

  ata: libata: fix lba_28_ok()/lba_48_ok() overflow (2026-12-16 13:50:35 +0900)

----------------------------------------------------------------
ata changes for 7.5-rc1

libata core changes:
 - Improve maximum LBA check to correctly handle overflows.
 - Fix handling of the libata.force boot parameter to correctly handle
   all matching entries of a device.
 - Remove dead fields from struct ata_queued_cmd.
 - Cleanup the quirk table to remove remove two quirks that never match.
 - Better check the support for and handling of 32B passtrhough commands
   and the sense data returned for these commands.
 - improve the definition of the ata_host flex structure.
 - use memcpy_and_pad() where appropriate.
 - Overflow check, message formatting fix and kdoc comments fixes in
   libata-transport.
 - Drop redundant checks in libata-eh (command tag) and libata-acpi
   (NULL pointer).
 - Simplify zpodd_get_mech_type().

Various drivers:
 - Replace custom GPLv2 license headers in driver files with the
   standard SPDX-License-Identifier header.
 - Use dmaengine_desc_set_callback() instead of manually coding it in
   some drivers.

libahci and ahci drivers:
 - Add Intel PCH-S RAID device ID.
 - Fix activity LED interface, stop the activity blink timers on port
   suspend and delete thes timers on port stop.
 - Serialize SGPIO register updates in ahci_seattle.
 - Fixup ahci_seattle and ahci_qoriq drivers to correctly release
   platform resources on removal.
 - Do not use an EM slot for the PMP control port
 - Reject invalid device tree port numbers in the ahci_dwc driver and
   the generic libahci platform code.
 - Remove dead code in libahci_platform.
 - Fixup the probe sequence of the ahci_brcm driver.

SATA drivers:
 - Fixup error messages, PHY init error handling and DMA resources
   handling on probe failure in the sata_dwc_460ex driver.
 - Fix messages format in the sata_gemini driver.
 - Describe the NSP IDM registers in the device tree bindings for the
   sata-brcm driver.

PATA drivers:
 - Avoid potential use-after-free in the pata_sis driver.
 - Fix message format, DMA control and internal private data pointer
   initialization in the pata_arasan_cf driver.
 - Improve the sysfs sysfs bind and unbind and fix FIFO drain in the
   pata_parport driver.
 - Fix PIO mode setup in the pata_atiixp driver.
 - Fix DMA warning message format and inverted an inverted DMA
   completion timeout check in the pata_pxa driver.
 - Stop only successfully started Gemini bridges in the pata_ftide010
   driver.
 - Correct error return in the pata_buddha driver to propagate host
   activation errors.
 - Avoid recursive locking in the PIO callback in the pata_ixp4xx_cf
   driver.
 - Improve register access in the pata_artop driver.

----------------------------------------------------------------
Artem Novak (4):
      ata: pata_arasan_cf: add missing newline to warning
      ata: pata_pxa: add missing newline to DMA warning
      ata: sata_dwc_460ex: add missing newlines to error messages
      ata: sata_gemini: add missing newlines to error messages

Daniel Palmer (1):
      ata: pata_artop: read the ATP865 mode register through pci_iomap

David Laight (1):
      ahci: Fix ahci_led_show() to actually return the status of all the leds

Dmitry Antipov (3):
      ata: use memcpy_and_pad() where appropriate
      ata: cleanup struct ata_queued_cmd
      ata: annotate ports member of struct ata_host with __counted_by()

Ethan Nelson-Moore (1):
      ata: replace GPLv2 license headers with SPDX-License-Identifier

Florian Fainelli (2):
      dt-bindings: ata: sata-brcm: Describe the NSP IDM registers
      ata: ahci_brcm: Initialize the NSP interface clock and reset

Frank Li (2):
      ata: use dmaengine_desc_set_callback()
      ata: sata_dwc_460ex: replace chan->device->dev with dmaengine_get_provider_device()

Haoxiang Li (1):
      ata: sata_dwc_460ex: Fix DMA channel leak in sata_dwc_port_start()

Hyunjung Ko (1):
      ata: libahci: delete the SW activity blink timer on port stop

Jingyi Sun (1):
      ata: libata-transport: avoid 32-bit overflow in ata_show_ering()

Lee Jones (7):
      ata: pata_arasan_cf: Use host->private_data in remove, suspend, and resume
      ata: pata_arasan_cf: Reinitialise completions and terminate DMA synchronously
      ata: sata_dwc_460ex: Release old DMA resources on probe failure
      ata: sata_dwc_460ex: Do not call phy_exit() when phy_init() fails
      ata: pata_atiixp: Compare PIO mode index against wanted_pio
      ata: pata_parport: Suppress sysfs bind and unbind attributes
      ata: libata-core: Iterate all matching libata.force entries per device

Niklas Cassel (4):
      ata: libata-scsi: document the MODE SENSE mode page functions
      ata: libahci: Stop the SW activity blink timers on port suspend
      ata: libahci: Do not use an EM slot for the PMP control port
      ata: libata-core: remove two WDC BROKEN_HPA quirks that never match

Praneeth Balasubramanian (1):
      ata: pata_parport: fix FIFO drain to read 4 bytes at a time

Roman Gardzinski (1):
      ata: ahci: Add Intel PCH-S RAID device ID

Shao Mingyin (18):
      ata: libata-eh: drop redundant ata_tag_valid() check in ata_eh_maybe_retry_flush()
      ata: pata_pxa: fix the inverted DMA completion timeout check
      ata: libata-acpi: check the _GTM return object before using it
      ata: libata-transport: drop the dead GSCR newline check
      ata: libahci_platform: drop the dead error check
      ata: libata-zpodd: use a single exit in zpodd_get_mech_type()
      ata: libahci_platform: reject invalid port numbers
      ata: ahci_dwc: reject invalid DT port numbers
      ata: pata_ixp4xx_cf: avoid recursive locking in the PIO callback
      ata: pata_buddha: propagate host activation errors
      ata: ahci: release QorIQ and Seattle platform resources on removal
      ata: pata_ftide010: stop only successfully started Gemini bridges
      ata: ahci_seattle: serialize SGPIO register updates
      ata: libata-scsi: reject reserved bits in 32-byte passthru
      ata: libata-scsi: reject unsupported ATA-32 service actions
      ata: libata-scsi: generate SAT sense data for ATA PASS-THROUGH(32)
      ata: libata-scsi: fix remaining passthru field pointers
      ata: libata: fix lba_28_ok()/lba_48_ok() overflow

Viresh Kumar (1):
      MAINTAINERS: Drop entry for pata_arasan_cf

Yuho Choi (1):
      ata: pata_sis: read the LPC bridge revision before pci_dev_put()

 .../devicetree/bindings/ata/brcm,sata-brcm.yaml    |  57 ++++---
 MAINTAINERS                                        |   8 +-
 drivers/ata/acard-ahci.c                           |   7 +-
 drivers/ata/ahci.c                                 |   4 +
 drivers/ata/ahci_brcm.c                            |  36 +++++
 drivers/ata/ahci_dwc.c                             |   4 +
 drivers/ata/ahci_mvebu.c                           |   5 +-
 drivers/ata/ahci_qoriq.c                           |   2 +-
 drivers/ata/ahci_seattle.c                         |   8 +-
 drivers/ata/libahci.c                              |  46 +++++-
 drivers/ata/libahci_platform.c                     |   7 +-
 drivers/ata/libata-acpi.c                          |   5 +
 drivers/ata/libata-core.c                          |  47 +++---
 drivers/ata/libata-eh.c                            |   6 +-
 drivers/ata/libata-scsi.c                          | 173 +++++++++++++++++----
 drivers/ata/libata-transport.c                     |   6 +-
 drivers/ata/libata-zpodd.c                         |  30 ++--
 drivers/ata/pata_arasan_cf.c                       |  33 ++--
 drivers/ata/pata_artop.c                           |  11 +-
 drivers/ata/pata_atiixp.c                          |   2 +-
 drivers/ata/pata_buddha.c                          |   6 +-
 drivers/ata/pata_ep93xx.c                          |   3 +-
 drivers/ata/pata_ftide010.c                        |  37 ++---
 drivers/ata/pata_ixp4xx_cf.c                       |   5 +-
 drivers/ata/pata_macio.c                           |   2 +-
 drivers/ata/pata_mpc52xx.c                         |   7 +-
 drivers/ata/pata_parport/pata_parport.c            |  13 +-
 drivers/ata/pata_pxa.c                             |   7 +-
 drivers/ata/pata_sis.c                             |   4 +-
 drivers/ata/sata_dwc_460ex.c                       |  31 ++--
 drivers/ata/sata_fsl.c                             |   4 +-
 drivers/ata/sata_gemini.c                          |   4 +-
 drivers/ata/sata_sil24.c                           |   4 +-
 include/linux/ata.h                                |   8 +-
 include/linux/libata.h                             |   6 +-
 35 files changed, 420 insertions(+), 218 deletions(-)
