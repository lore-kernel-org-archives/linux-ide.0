Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152650;
	b=OGx9EYIwuii1Ik1ueX+tHfjXIf5xCrRxTbOa5EecS2S7KA8VRO9+tANkazx1Zb1v7gPb
	 Olh2hnwn5HvhI2PsXAHEU8cDfLih54W5hn2quSnuJbzXAeQvVC2aHJI+0j8WdUKX9qBEq
	 aVBz6KCgCAn0LucYT2HZjtcn277R9qZGsTPAvK/a4bR5A3iZhaM77xNtxH3mxFlK3Lzok
	 +VNM0LjLqZ1oHTGURI0j/ds6coUFidZEQ2Z9wAlox6uyULbDaIoKjJg1sAPdK0QbHjE2m
	 Atd1D49BUk2jYK+UOBnDxwmT4M0iotI3TL8orqLuJbQUGjmbwmjv9RnAj/E/XNBYZ/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bvdniZtPVra9DUVE0DZokuYRFGq8oqmjtzZoqCwTvb4=;
	b=LIZ7mzwnM9a9KsjsXjW/AlIeuXN5QnbNH5t2jWT3R69fWS1dDmcFtCaT8/ytf10t6lva
	 FlxaQgZYYuyZ28i9IRHK8VDe7pEyfx6kpNVLgqh+gtZUoE/qv2F/maika7xG4e8yWXYzb
	 iydILruIc++jPRzRUCldQa1OTjhEcxjeINyBySQgeDt1JIm89RkQ3La7wffXZwXyBK8VD
	 ICV/AFDeJw0R+XTl+3oDAdZba5gV9qeHFWMw7Y1HGsO4X09Ycg0492flfip8/9RlLztIM
	 chXDqgLeRf0awMOu3qhq90AJiZ/6oSpnuTpJ4GTjmptTnRIQM1QWkWYXDyukfo37JkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRODYfvq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A46606A31A;
	Tue,  1 Dec 2026 19:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRODYfvq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152649;
	b=iTskm7qByEz60+NsoAd5DtbR971D9vPuizuiRMCGhJDo9ZgRFf47f8lfBFu4jycU1fiV
	 Pni9itQgAUvXIwvHxaKWBX3FWH3xHI85+ItsejSTYd22LcqfR117MvpVyjAJPXbwYjX42
	 A3r/lkdbVtilWr39ulmzWRFNgpFOmTYscC1NArJ3CRT2GhDPaujsAtPS/0ATkCytMEvrR
	 DfjD/u8x4wnZr/dC88i86ZJ5I+MJuHPIa5qHcHYPdUPY5tFgrZmvYInVl86LF85arKT/y
	 1HrYLP5JJKdYCiOG4nvt6CyM7h9ncLhfdTcnQF+YrhmRPQ5fUvvRLxDFkl5ODah82NQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152649;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bvdniZtPVra9DUVE0DZokuYRFGq8oqmjtzZoqCwTvb4=;
	b=Vvi5+AvPvKkumh48vrAkhDUGFYnjQ6ujOiPeOmGH4l4Na6xSG8zZIrT6gurdMSjhRBun
	 N8j3E8ad4h3jF+UWZ2Lc0z8aM0NNr5nXjHe/BzTAz90WLY+z1AhHAUTI+ADpVs2qnBQvA
	 YtRvstqSmUaqqlT1z6zgke2NOioktjbEynEewgQvcfGDOgz2azjr1qtZf/gp/dMyC3fr/
	 Ip4K9K3oYImvOI6rZ26wXhwBg1gUovKCJODfi9US83jIIzJBnVHnSzbBk0QWNw8jIYqmK
	 RljQOQfE4z2OQ8N6rGzqRpyBpAdDqtFGTcnAR2dEsWTEFWHOSPDohtoBcRNCod+ys0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF8341F00893;
	Tue,  1 Dec 2026 19:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152649;
	bh=bvdniZtPVra9DUVE0DZokuYRFGq8oqmjtzZoqCwTvb4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IRODYfvqYoqc9DwMBtPYHtRpAI/flHundt71rI67PcF2Z4hXhY0EyseCbI2ielPln
	 4stAIQSX6kzkRy7co3I2AkaVH1Gs9fW49KXoA7nGUj0lJ7NDFKQ/vw7r8SJ6KY4wSn
	 M3fOCAkw2We0MVDcFcrEfBa1hwpzGbkom8WIfWPBMa/zI+oYF7gW9Va1H83jwY5XLT
	 gMLoiFxuuu3P2NUjH/wuxTDdvv0QBXcHTnCp8Cpcnz7S9dUtmuLA+QwxN4gTNvXkPi
	 7owkN7XHoowrwkBseNT9lcEuzwXnTAlIA48zXdFqNWbTf5x/jNuwIHzQZJ8oCguDs5
	 AvVmTJAnWVT5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 60F8C4EF3F;
	Tue,  1 Dec 2026 19:17:22 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:17:11 +0400
Subject: [PATCH] ata: pata_macio: Do not disable the PCI device on suspend
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-d104-v1-1-df4a9ef2b79d@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVpJ6WJq4gFOhgLpINIpHdXL
 L/kf+8GocAkUGU3BDpZeF0STJ5BP7XLSIp9MqDG0qA2SnBT3mirqMXCWXIW0UHKt0ADX99V3fy
 Wo5up3989xPgAnl4zNmwAAAA=
X-Change-ID: 20261201-s2p-d104-ea2574e74227
To: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Philipp Stanner <phasta@kernel.org>
Cc: linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>, linux-pci@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152641; l=3033;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=j0ZGRiEgB7QV2nLkYBgbZHY9oHs+pcnsO4kzb0X0nKc=;
 b=j+c3WdohuHnTtGPvPJVRIGRwr7lIqXdsbQGb7Y9oiD8Qcb1xePrCQsspBssVMGS8WarVacBub
 yXurFcrRkPtCZ1uvDs+HZ7feOdkTCQcoq3USk2s0x+HFr06wfRfcbIe
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

pata_macio_suspend() disables the PCI device with pci_disable_device(),
and pata_macio_reset_hw() enables it again on resume with
pcim_enable_device(). Since commit f748a07a0b64 ("PCI: Remove legacy
pcim_release()") every pcim_enable_device() call adds a
pcim_disable_device() devres action, so each suspend and resume leaves
one more action behind. On unbind they all run, and every one after
the first warns about disabling an already disabled device.

The device is enabled with pcim_enable_device() in probe and stays
managed until unbind, so the driver should not disable and enable it by
hand. On suspend, clear only the bus master bit, which is all that
pci_disable_device() did on this hardware, and set it again on resume
without enabling the device.

Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
I found this while checking the other drivers that call
pcim_enable_device() again on resume, after the discussion of the t7xx
fix:
https://lore.kernel.org/all/20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae/

Weidong Wang's patch for ata_pci_device_do_resume() fixes the same
problem in libata core by switching resume to pci_enable_device():
https://lore.kernel.org/all/20261128-kbug-l080-v1-1-90f7309990ea@illinois.edu/
Philipp replied there that a driver should either use only pcim_ and
never undo it, or use only the pci_ functions. This patch takes the
first way, so the device is no longer disabled on suspend.

With the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix. Not triggered at runtime. Compile-tested only
(powerpc pmac32_defconfig), not tested on hardware.
---
 drivers/ata/pata_macio.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/ata/pata_macio.c b/drivers/ata/pata_macio.c
index a11a1eae2ae8..ba946a4116c3 100644
--- a/drivers/ata/pata_macio.c
+++ b/drivers/ata/pata_macio.c
@@ -788,16 +788,8 @@ static void pata_macio_reset_hw(struct pata_macio_priv *priv, int resume)
 
 	/* If resuming a PCI device, restore the config space here */
 	if (priv->pdev && resume) {
-		int rc;
-
 		pci_restore_state(priv->pdev);
-		rc = pcim_enable_device(priv->pdev);
-		if (rc)
-			dev_err(&priv->pdev->dev,
-				"Failed to enable device after resume (%d)\n",
-				rc);
-		else
-			pci_set_master(priv->pdev);
+		pci_set_master(priv->pdev);
 	}
 
 	/* On Kauai, initialize the FCR. We don't perform a reset, doesn't really
@@ -898,7 +890,7 @@ static int pata_macio_do_suspend(struct pata_macio_priv *priv, pm_message_t mesg
 	 */
 	if (priv->pdev) {
 		pci_save_state(priv->pdev);
-		pci_disable_device(priv->pdev);
+		pci_clear_master(priv->pdev);
 	}
 
 	/* Disable the bus on older machines and the cell on kauai */

---
base-commit: d8f7cc53ae072fb64f98d95e1acb7221a5fd6eae
change-id: 20261201-s2p-d104-ea2574e74227

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


