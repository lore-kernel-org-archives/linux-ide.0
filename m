Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020589;
	b=Qz48NOsSHnTYGqYh+0VdoIqIFlzTI3yDBLFd+ktTdzq97dzawD1RydBCKJ4OCzDpUSH8
	 zg00XV41wrRsq89VNBP33RdA9c0Vi7TvBbo3HxBHgW8Cxxf3Jo+FmrC64IE+GB/rC2q1Z
	 9nxgIQtqsDsdiMeTcNVb19QA6gkNmmiOMqtWEz6kIMtHcrkT8mjxpcHh3r3MKx7mVyS5E
	 kL+9hbyMeGzYa97Qf+Ulppdn8VI3mWKfb+zAbUcBKhb8OOjnJwJ7is4JoqMym0ErsI+oq
	 xiGbJhUXxPx00JpfdySWEI8YR16xzrVosSVRgyhZjWh831wv4DPaKjE4ygfDEtBMNpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2tNdEmf8xIs7oa0sQeL2Xv+WGUIGMINppK3Xjkx/YB4=;
	b=z2GFnBMDzdQcmCNVZQMYHsvEkveD92mpe2YbQ/WuesW0NmZWiPXQHC+r7s68q6KL8zvi
	 R4uI0yp45+/865lRhIEUKtLLH8aI2ZNvQ5aeEILvD2lQirEKyn5VpYdGCJxKI/PbmBZtB
	 jGwFd4ybsLtQdRcfIGvoohun/wwQ+faz5MIo0gOjk1Wkz9qDisPhCBvFEIbUhF++MA1HM
	 pxTCgxcfG9ai0EWQj/UhNjfnoYliEyNojZJy2MhqjeCI5fcUCGn1vwCX2dwjiwnoAeANc
	 +kXngdIB2B4PAId/Ds6BJKOGggesxbdzQZw+js+FTDKl6OOZQS1pW/7sbRi1zN2IMeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIIOwaJw;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA41C606A320
	for <linux-ide@vger.kernel.org>; Mon, 30 Nov 2026 06:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA41C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIIOwaJw
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f046b0adc0so57045275ad.1
        for <linux-ide@vger.kernel.org>; Sun, 29 Nov 2026 22:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020588; x=1796625388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2tNdEmf8xIs7oa0sQeL2Xv+WGUIGMINppK3Xjkx/YB4=;
        b=xIIOwaJwN5e3HzOjdqCd71Q+04SMUMBNgguLenqJNwbH0Jp7LnkJseLUuQvso+pVgU
         SsEFH+HFumdQ7yq3z2zWzLUutx4DSK49n9FC68IEJ0Twr5NqDBBlabiTwg5kEfi/EqxS
         cosyjHtZLp25OHBczMeBGn9//xLEnnR6dGZCmekJZ0uuA9hQhLR1wxoh87kUcdpo/ReI
         18L6nrUKN8UGQsck28auFP8DxvL63ggmiOpavN7fnhoHDy35TfrReUkMybH26psNqBUZ
         n0W2gH3DXFEmJFHkHbX+AXYXIACnn/dL62hDoT3V+RrYfppcaEm8UDR2I31MiqLVl2Uz
         BKzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020588; x=1796625388;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2tNdEmf8xIs7oa0sQeL2Xv+WGUIGMINppK3Xjkx/YB4=;
        b=kuRhaintjnfgo+79AmoCbBCAKuga8GmSKpPgw8AJtKcaUbYxKh/AulHC4jxbJmIWBN
         vE1b9/ajfLIkQDpfLhOYNFyHM+Cp0/JB0cF7wpH0tljwEkOWSF6+7GoDdTIXXlmqD33V
         Jo02eGhjmfxNFOVxWGJZpfi/5DMPWOOCllhzOc6KbLaGaQBnY8OYecBT1HraLHU7Xiur
         /DLOasGrUfiEVcH6AXrPhwErptCxLFWknaShBx4ZU1zUpcAEXZeA6J6H6VS4WwqNwANh
         ptV/EH/yTlD0MGkSi7mlwS1waOhMtt4JcRvW2IRJgIcS+TcmYLUZLzmWnBsNjsTruVUr
         QLkA==
X-Forwarded-Encrypted: i=1; AL+hErGthfCvDmZBnRb5CM6SC6EaqMvrIxOS1lyej9Yf38xmcYLXEAIsxLOmdIHwqe07GTvxIoyz1o8VQFA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C6qORarcwZDCN8fUlcmc+aKTJDk6KESbNlQBHUhZHypcP9vio
	BbvIhODolEEAQOdv7R7QxxrsY/K2+UUsJwSbqr6XMzL4pK/U8q9hLUey
X-Gm-Gg: AZFdTZc9jbfHJaJowxWl8ykBf88M/Cq71uiF+5BuuqARugJi0KLXBIuSVvp7kW0M9ZW
	V0XgBhXCeW3g29NzSESQclWC9wqaLrpfIT9B2C68Yc1tP3fGoIpVvlEn2F+53eja0BhUVXMZKd2
	1utSqDjfPQgstSoNQjXZgpwwF67gZnDIn5MzjnnHjnWezaSJ3ApTyqYDYELEPpXG/90kYl01/OE
	ARw2hxNTj7vU5hPKbCoOvUWNVXLp8nsJUY5xysO1mprD9G6AjN5MVoZU3VrPMwIVtT2OCk/mqXJ
	7JXE9stMx4pstmYKZqKDPS5aspXFOtm75unvsgYs8gs0+33Lbcy4gZ2WDCRgjeLQPX9oOqQkSdV
	REpmhjgbAhRu2l9lKpkcsNveI3V4i3e4vth4KYEmIpz8PiGqgJvkAw69hLgWpCIte2D3gBbVmCh
	RJEdPgirzrCtkh1dXHbb81z9/9xqWey6O4Y2RMqzWGv9RsMD7vAb3xhhEYuts279r1CHQ8i7AdR
	3CO4+NLyxAmRHImqwm4/djqH4LS6T6om0jIwXbaAk10jjTeTLeL4DXbevTz7up/shygzMftATpi
	RkkwE8zyLMGi+FMRYm7kunoNJbw=
X-Received: by 2002:a17:903:b0e:b0:2ef:f9a6:1e5f with SMTP id d9443c01a7336-2f03f144747mr304774725ad.27.1796020588198;
        Sun, 29 Nov 2026 22:36:28 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm160816995ad.63.2026.11.29.22.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:27 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 0/8] phy: core: Add phy bulk helpers support
Date: Mon, 30 Nov 2026 14:35:59 +0800
Message-ID: <20261130063607.294823-1-inochiama@gmail.com>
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

As discussed in [1], some drivers may do not care the difference between
phys. Instead, they only need to treat them as a group and operate them
together. This means a bulk operation is needed.

Add some bulk helper functions for phy core by referencing the design of
clock/reset subsystem. This can relieve the driver owners' life who needs
to handle many phys, as well as each phy error reporting.

The example consumer driver is at [2], with the following function used:
- phy_bulk_init
- phy_bulk_exit
- phy_bulk_power_on
- phy_bulk_power_off
- devm_of_phy_bulk_get_all
The devm_phy_bulk_get_all() is also added as a simple wrapper of
devm_of_phy_bulk_get_all().

This patch set also includes another two porting for cadence PCIe driver,
and the the IMX SATA driver, as I have the document of these two device
so I can verify the PHY timing requirement. However, since I have no real
board, the driver is not well tested. Only the Specemit K3 PCIe driver
[2] is tested with this patch set.

Note:
1. The patch still uses -EOPNOTSUPP for dummy blob. Instead, I send
   a new patch [3] for fixing the left function.
2. libahci_platform.c is not ported, as its getter require additional
   check on the DT so it can no be handled by a simple bulk get.

[1] https://lore.kernel.org/linux-pci/ak9KzNFF26B0Kttz@ashevche-desk.local/
[2] https://lore.kernel.org/linux-pci/20261125041523.242588-1-inochiama@gmail.com/
[3] https://lore.kernel.org/linux-phy/20260929084739.467082-1-inochiama@gmail.com/

Changed from v5:
- https://lore.kernel.org/linux-phy/20261125043639.249525-1-inochiama@gmail.com/
1. Apply Vladimir's tag to patch 6,7,8
2. Add test state in the cover letter
patch 4:
1. Move affected function to patch 5 to fix compile warning.
patch 6:
1. Fix wrong spell.
patch 7:
1. Fix spell error at title
patch 8:
1. Remove unneed error information in imx8_sata_probe().
2. Add comment for why this change is possible.

Changed from v4:
- https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
1. rebased to v7.4-rc1
2. Apply Andy's tag to patch 1, 2.
patch 3:
1. Add this patch as Andy's request for simpler bulk api handling.
patch 4:
1. Add reversed recovery operation in phy bulk operator APIs like the
   reset subsystem.
2. Use int instead unsigned int to simplifiy the error check.
3. Fix wrong error handling in phy_bulk_get()
4. Fix document of the existed bulk API.
patch 5:
1. Remove unnecessary num_phys and device node check in the bulk getter
   API. Now it expects user will give a valid input.
2. Add devm_phy_bulk_get() and related helper function
3. Add devm_phy_bulk_put_all() for future porting
4. Make all dummy handler follows the same semantics in other subsystem.
patch 6:
1. Add missing doc of the all function
patch 7,8:
1. Add these two patches as an example for phy bulk API.

Changed from v3:
- https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
patch 5:
1. Fix spell error in the document.

Changed from v2:
- https://lore.kernel.org/linux-phy/20260904083709.425893-1-inochiama@gmail.com/
patch 1:
1. Add Andy's tag
2. Update comment for phy_add_device_link
patch 2:
1. Add Andy's tag
2. Update comment for changed function
patch 3:
1. Remove all unused function and make the dependency as static things.
2. Update comments for struct phy_bulk_data and left functions
patch 4:
1. Remove all unused function and make the dependency as static things.
patch 5:
1. Add phy document for these newly added apis.

Changed from v1:
- https://lore.kernel.org/linux-phy/20260831025319.94886-1-inochiama@gmail.com/
patch 1:
1. Update document.
patch 2:
1. Fix document format.
2. Fix several document description.
patch 3:
1. Split into two patches: one for non devm helpers, one for devm helpers.
2. All the bulk helper now use unsigned int for counts.
3. Fix multiple the while loop statement.
4. Rename of_phy_get_parent_count() to of_phy_get_count().
5. Fix some 80 line function problems.
6. Use PTR_ERR_OR_ZERO() to simplify the error handle.
7. Fix zero value in the document
8. Use two separate release function for devm helpers.

Inochi Amaoto (8):
  phy: core: Add common helper to add phy phandle device link
  phy: core: Add common helper for get phy phandle by index
  phy: core: Make phy_put() ignore NULL and error pointers
  phy: core: Add phy bulk data helper functions
  phy: core: Add managed phy bulk data helper functions
  doc: phy: Document some bulk helper functions
  PCI: cadence: Use phy bulk data api to simplify the logic
  ata: ahci_imx: Use bulk PHY APIs for calibration PHYs

 Documentation/driver-api/phy/phy.rst          |  40 ++
 drivers/ata/ahci_imx.c                        |  54 +-
 drivers/pci/controller/cadence/pcie-cadence.c |  62 +-
 drivers/pci/controller/cadence/pcie-cadence.h |   2 +-
 drivers/phy/phy-core.c                        | 546 ++++++++++++++++--
 include/linux/phy/phy.h                       |  69 +++
 6 files changed, 644 insertions(+), 129 deletions(-)

--
2.56.1

