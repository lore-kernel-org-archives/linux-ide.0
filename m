Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614109;
	b=sQ3o8/iPmOW/h3p8I18xw4DOJ6c62l/MSy2hHhHCVnmFftIKWjw6smrdE/xXknhG4CRu
	 czE698MJ8j2d5s0LtHHJ+ullm74Her6BBVXPAAbtQ+NLOs0R6RM/Jrowdc5vQ23NBw17o
	 kgYxTWsRgoO/+k/hdal5p9urJjb16Tqr4Wy582M+nUufNlVCzbJIWrt4xYRnsmtvL1FV0
	 kN2Hp1CFvvpwQJp4kC+X9ex1GYW8hbsTttROhISQ/dC9MSunJZqLKOtLU6QCLNgXN6n+b
	 Ipw5Yh6psFGbPnbMoFjgL3KXPZqAFkTYMyMwUoOM+KpcGVYu/s9sA/xn9Fh+hRkxsug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NDxxMedmtLSypyIuKnIY12ex2c5sRxYeQ1Zii4igfUs=;
	b=rl2V9nnll925lXpfyOBD0eEjm9wY6FJ5NYcwY2oy8aMBx0ORVJ60V4fIO1unTXthRqaD
	 nMI2oNyCJJPUNYruy/wxVfdutMR0khPuP0jXqkW0MQiN40VuQKweDHnv2CEBsZvO6t15j
	 ++8DCGuS9YeieVbLBLuQ19KNISOvcX1ZpXspNPr2iMVWph9OgJ0O4cUiZJba3Yx6UN+0x
	 rPGyaLftxXstccbxbWIZ3cna6nHxQ5C8E2qChKrqBXBhNznFkW8v2+FMrFSISVRHCl3Mt
	 IeKRqtUwxvrMUI/D+hxPPqFW1W8YfEW2zjRH8g7vnQaWYh7lFrvWawlX/K5gBvPAhbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujIKh+A5;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B407606A31D
	for <linux-ide@vger.kernel.org>; Mon,  7 Dec 2026 03:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B407606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujIKh+A5
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so1180021eec.0
        for <linux-ide@vger.kernel.org>; Sun, 06 Dec 2026 19:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796614109; x=1797218909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NDxxMedmtLSypyIuKnIY12ex2c5sRxYeQ1Zii4igfUs=;
        b=ujIKh+A5CQehjxiNLbbYoXOX58fuQ4We2tQnOeSFJv8ZwF/NH1oJ4W6f/eafLlK1Tn
         IBhDgY0H5PItcF8Rzh1/jpgSt1xYdOgNftf5RQzrSIhzme/wp3Vg5+vW0IwnF8E4AgEv
         VOBUuj6UhqbleoQFykQtRHICy1VzCfOTbY2gWsQmTEIKvp1g9zk3bfqXxr95Eskz2jZl
         /sK7fZh6zrhTLaAqElCgVoFzrKeb3J34yFHKRyHULOwvnAbwg9E5DxMgUPE9z1F39VsK
         U6j+wcAQKoJ5sPuwMKKncoVjai16r43G2ZdiBcVbJ/dUXCXEQ7FOph0UCB+OU2oLz66A
         txwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614109; x=1797218909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NDxxMedmtLSypyIuKnIY12ex2c5sRxYeQ1Zii4igfUs=;
        b=lBXeHy3+ekcFRXuC0KZ+JOOu6SdyB+QXCy41DFcXV995Pmj5BpoZR4Td8IJ3Q735yZ
         12TKXO+Cz+Po70UA7hhorsxWVMLNqUu9NO+0RBOISv3buWfd0Ra0UXgUR+yCGQtZesux
         1cFAvnJ73OOf0bBj9QuC/JxDgQ5cTizRlbYZCBkANZDSHK7/gpwTQ5a3HffeKNRKlLhu
         pz4BV08LJC/VuK9La0PGB0uTdKiZdy+zhmnlOWFdFNjjh9iIQ/b+fONj77iSfC2wf5R/
         IDcOVBMF78K0lb4FwdLtIeGsT3sWWB3AdgiB6vCdnDnA5jU0S7yBQGAFygT1FT3Xtw2H
         +nUQ==
X-Gm-Message-State: AB4q+uGA0csvsPpqb2o4lZuAj2e/5GsyNtN5aBxfZjBnelYorC9QFjN5
	JAalPhPwBPTXB+Fsj72Opdh8Eun6rqdoMRGT0yVr0qbCGEjr3wQa2jM0aCKZziN8
X-Gm-Gg: AZFdTZcWSnz7O7rvlVjjoy4s/mB3JUrpj9aBFrgLMRkP331inVB0+2XeheV7DCzzPDV
	06HST7vNg6i0kIZIbXfUV7jS1CPj7cLY0hgjTtMbFjqzEHT1iuoBODelj0bh566IDwZEPoO5mkl
	aH68h0C0S9ZRTx1PGiPG+bPWSfWn5Cqir3ZGvGpqeV237oTfkrjSY607Xxvik103k9QCU5OFx3+
	KJ/y0tPoN8dfXKUs2ErBZ7mFUtUkLFAOmf4hDRg/ctADWsVmUDxL17MWTPAZ6NJO+JeWwzLokaC
	4y/fL7cMIgpMdMXQQRMFSPKv1cPKSYu90hyx5cc3qWjOgWh/zuoY/C91Y0Dje5HcChbgUE1IHaF
	yHR+yXUDKMe/0TnuWuZmMrl7jMhPEKyBvN8Bl8LnCqhfqiN4pxHZ7Zt/jcoXgGvAc5omj4dy+Oy
	Fqrlj5ME/wl/0CEwX2Z19W8dzngpRc7NMoQNzifg67YdN9oYJnN61aT8srwdfsPNbqz0fQrOarj
	JeBPRnif1Xsh311GHVe/+U48/nIFSV7+loPcNSwVY3RorLNnnHjhCZqkQlR+rtFT2FGnwIo5ee2
	pzlJGdCYoHHCWngBj3upGDgyOeZWNloZVs5rGtLQI+NGIY1GLxMGmzps6JKRDYlKPqapxuKPl64
	ZNk3DerUFTXXlMBrVSZ+EYshub07V65k19vxRPzzrsmMGReaHcq9i5sz9okBrDyR+gNFBG4MTDw
	V0tuikPtbxj1WjoUlIn8w=
X-Received: by 2002:a05:7300:c8c8:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-387521b31c3mr9590296eec.31.1796614108585;
        Sun, 06 Dec 2026 19:28:28 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm61118575eec.18.2026.12.06.19.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:28:28 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-ide@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Viresh Kumar <vireshk@kernel.org>
Subject: [PATCH] ata: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 19:28:23 -0800
Message-ID: <20261207032825.18486-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A few files in drivers/ata contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to remove the file name from the
header of two files, which is bad form.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/ata/ahci_mvebu.c     | 5 +----
 drivers/ata/pata_arasan_cf.c | 7 +------
 drivers/ata/pata_mpc52xx.c   | 7 +------
 3 files changed, 3 insertions(+), 16 deletions(-)

diff --git a/drivers/ata/ahci_mvebu.c b/drivers/ata/ahci_mvebu.c
index 8744dae41612..98ff26096f97 100644
--- a/drivers/ata/ahci_mvebu.c
+++ b/drivers/ata/ahci_mvebu.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * AHCI glue platform driver for Marvell EBU SOCs
  *
@@ -5,10 +6,6 @@
  *
  * Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
  * Marcin Wojtas <mw@semihalf.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/ahci_platform.h>
diff --git a/drivers/ata/pata_arasan_cf.c b/drivers/ata/pata_arasan_cf.c
index 12f1324461d1..13f90ec168c2 100644
--- a/drivers/ata/pata_arasan_cf.c
+++ b/drivers/ata/pata_arasan_cf.c
@@ -1,14 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * drivers/ata/pata_arasan_cf.c
- *
  * Arasan Compact Flash host controller source file
  *
  * Copyright (C) 2011 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 /*
diff --git a/drivers/ata/pata_mpc52xx.c b/drivers/ata/pata_mpc52xx.c
index 6400278d5314..0ed31a0a940c 100644
--- a/drivers/ata/pata_mpc52xx.c
+++ b/drivers/ata/pata_mpc52xx.c
@@ -1,6 +1,5 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * drivers/ata/pata_mpc52xx.c
- *
  * libata driver for the Freescale MPC52xx on-chip IDE interface
  *
  * Copyright (C) 2006 Sylvain Munaut <tnt@246tNt.com>
@@ -8,10 +7,6 @@
  *
  * UDMA support based on patches by Freescale (Bernard Kuhn, John Rigby),
  * Domen Puncer and Tim Yamin.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/kernel.h>
-- 
2.43.0

