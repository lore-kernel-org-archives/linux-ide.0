Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989238;
	b=zto6FN0EDxd54s/6e1mGcgLKRejsbAmdZhf6a4vRF6NPewK1+W6KkBAvdPdCuTgIjlEV
	 m9ZwUwiAIDmL2A1fr1PH5/BEhTWakg0xkUyUSvOEBwBU3DfOnN/V5YIesZ7cI/f6xu5EO
	 GZ2KQs6HBLvHo8OyJLjfJGhpUKQaMMIaLOiF0i12RcyZoP2l5jxjp4W0pId96L4OOhp7y
	 Up1dIhgIXiLu75vmiPdcyoA/kpxafwTkLioygrHsQnoOxdPEaW5TDHCp1bUQ/cj4ipSpU
	 42DlnVCrzK41KdmDvbWLKe82rSznzivdvPeqOIV0lBDIDNbVKRiUAW8NmE7q1okET/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989238;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oFDRMM/f/4BUkN0vWEfttkiBqZNtfZ3dLd9CfFFDi30=;
	b=5i3FGM90xts07W8ZpkOoWOb35jRMzu/D9vJfA6dvNN16tv3sdDuZK72CgOkIxqy6KI29
	 o4GE0dfU9ABR7P9tWfgUlGa81VBDYfMkK8beyr6ode4uD+AM/NToiIgRhe7D3bV89O1Ic
	 rfX77CDiWXFMBK7dbFTdoVfaPalODoE0OFyIk5vfDFe3Op4STLFBfvdE60m/Fd87Xmrfa
	 GHozl19qsINuhaX00ZLu3Oy1kyHWsbfUEQMiZIPX3P8T/4FCjKhr1eggHtKFUeXSPjDrD
	 19OGq/WqS43UvjWFHQP9mgynoJVQ8Qhw01GxFoEM6OPaQTuDpTGeo7lHDGP58yINRgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7TEMPyi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EF3606A330;
	Fri, 11 Dec 2026 11:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7TEMPyi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D47C1F00A10;
	Fri, 11 Dec 2026 11:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989237;
	bh=oFDRMM/f/4BUkN0vWEfttkiBqZNtfZ3dLd9CfFFDi30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K7TEMPyi4QgjimoqN5E5J0zf+Akr3nn89CBQmLiMufHuA6brNaJvX39ZGDk6nopFu
	 EJUImeFQTKOrcmjQyo+a9FWUD8EjRFuDpYEfGb6xCa1Oq/hO0blrmQu5SdA0x0ITv3
	 /yp+6fsebnJq1Y1Skj8MjIfErO3WXY79JR6q+CyULC5N1ybHc2q/t7Hi+OOu9bsVtA
	 6kBLzZqBtwDuG/egjWhmkDnIGrOOKnvKprM5VAP/vAd21nPttQwZsvcRW9j9NahdhL
	 5MNmPqgvtCXMsfxqLU7baQIp+fku7saMw2GLwTdRlZolDj2J/Egt4dzAPlB70m8710
	 HpHN6YXCgmBGQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	ATI Inc <hyu@ati.com>,
	Jeff Garzik <jeff@garzik.org>,
	linux-ide@vger.kernel.org
Subject: [PATCH 6/9] ata: pata_atiixp: Compare PIO mode index against wanted_pio
Date: Fri, 11 Dec 2026 11:40:17 +0000
Message-ID: <20261211114020.3542807-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211114020.3542807-1-lee@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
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

In atiixp_set_dmamode(), wanted_pio is a raw PIO mode index (0, 3, or
4), whereas adev->pio_mode stores an XFER_PIO_* constant offset by
XFER_PIO_0.  Comparing them directly is always true and needlessly
reprograms PIO timings on every DMA setup.

Subtract XFER_PIO_0 from adev->pio_mode before comparing with
wanted_pio, matching atiixp_set_piomode().

Fixes: 669a5db411d8 ("[libata] Add a bunch of PATA drivers.")
Closes: https://sashiko.dev/#/bug/linux-a0c20819-a4f9-42af-a06f-e7d4e643779b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: ATI Inc <hyu@ati.com>
Cc: Jeff Garzik <jeff@garzik.org>
Cc: linux-ide@vger.kernel.org

 drivers/ata/pata_atiixp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ata/pata_atiixp.c b/drivers/ata/pata_atiixp.c
index 4c612f9543f6..a9eda86aa3e6 100644
--- a/drivers/ata/pata_atiixp.c
+++ b/drivers/ata/pata_atiixp.c
@@ -193,7 +193,7 @@ static void atiixp_set_dmamode(struct ata_port *ap, struct ata_device *adev)
 		wanted_pio = 0;
 	else BUG();
 
-	if (adev->pio_mode != wanted_pio)
+	if (adev->pio_mode - XFER_PIO_0 != wanted_pio)
 		atiixp_set_pio_timing(ap, adev, wanted_pio);
 	spin_unlock_irqrestore(&atiixp_lock, flags);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

