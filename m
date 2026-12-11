Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989227;
	b=WuPz/l+r8A0TP9BMRO/PItMBXwJhgRoKeKINvWyxIP6FB7Chj4HqVYKEGW1GAOwF5TPd
	 VMv33+QsC65NcdqgCQO7gkoFvmldSIfOV8F6ErRvqK/sS4dFsn+XsMdPEDQdx5hDodjaV
	 iQ46aP/OeqnW2gP/nhhLlq9RbKAoI63uoHnk88u5h/BEZgVfgUSrYNKRLmctcQK9a6clx
	 4/mjL9iNCdTemwO7EjqLORBs3039bf2NtopqXBQ07yxESBTppd1fMLcMKSOOcDuNCTBRo
	 2nMItR14em3wztFiDMB+gkuz8l8mvYJ/RRrhDZNGZPg6+q+CaRL83UqM3DuWpwqfJaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dLO0yerDbN5VwvG5tL8+k2zlgW9DpwHKXAIm519k788=;
	b=jAcFDLrE7BN7CIlLYgPJSiISWdVDsRzJRXgD6SUxXn2+de8QOOMyzCmad9MAcSA0BziC
	 u6C01x6k6ZMI5pjKhpK1AXySe94QOyaNQA4CtSS5tLb3ucmJTTC+K80aImU6UvQ328Kkl
	 FWaIWfGr4bsrldzAAEaN22n7yTFPHQTgSXHQfq4vq/KIKghPEtUaXUAKR49w56Gp6eWyn
	 QTHeJ4fBn8mDeLeQUZ+blxxy8gCZ+PX87H3HO1srhdSSt98qzOhw4e0Cwq/16Y33WN1x4
	 cxWt2zK4Qy1Dq9bx+mQ7MJUry/ICeksvhNe5I45Q+NbQmUuiTTU2XOFwWfHcz3VtDBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMwVHlje;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E02606A31D;
	Fri, 11 Dec 2026 11:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMwVHlje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FBAC1F0092B;
	Fri, 11 Dec 2026 11:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989226;
	bh=dLO0yerDbN5VwvG5tL8+k2zlgW9DpwHKXAIm519k788=;
	h=From:To:Cc:Subject:Date;
	b=WMwVHljegQnouDi8ZKYogVt4ajn/jCTufIAaCITeuSGrVOzdcpieveCgevE47CAoU
	 ZaWX2atYk3pfGssX4Rxjci1HcOQ2w3wh6fetXB6v2++pLI56xAkPx7dmkAINvgqVmE
	 X92fKlhgnuxvu2sI/TGPqJfxgwJdAZRR7XdMA7kRMV3npxRSk4/Wb/bfQJBWrC0D5z
	 DhYHJDUS4ECsStiml57EJUS3FTbx3hvF1+tJPutOEwFrvO0AaA8nvdUw8j57XIO/+e
	 JGkdxeGoUHpsjNQ5gCndOLJIlqbn2zRGrim6T3BGJBYiSxxu5h0JbgcSBI+/Y2/Is9
	 gxjds/m8Udx7g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Grant R. Guenther" <grant@torque.net>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alexandre Torgue <alexandre.torgue@st.com>,
	ATI Inc <hyu@ati.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Francesco Virlinzi <francesco.virlinzi@st.com>,
	Hannes Reinecke <hare@kernel.org>,
	Jeff Garzik <jgarzik@pobox.com>,
	Jens Axboe <axboe@kernel.dk>,
	linux-arm-kernel@lists.infradead.org,
	linux-ide@vger.kernel.org,
	Mans Rullgard <mans@mansr.com>,
	Mark Miesfeld <mmiesfeld@amcc.com>,
	Niklas Cassel <cassel@kernel.org>,
	Ondrej Zary <linux@zary.sk>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Stefan Roese <sr@denx.de>,
	Tejun Heo <tj@kernel.org>,
	Viresh Kumar <vireshk@kernel.org>
Subject: [PATCH 0/9] ata: Fix probe unwind, DMA, and lifecycle issues
Date: Fri, 11 Dec 2026 11:40:11 +0000
Message-ID: <20261211114020.3542807-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series fixes nine probe-unwind, DMA-mapping, error-handling, and
lifecycle bugs across libata and ATA controller drivers.

Cc: "Grant R. Guenther" <grant@torque.net>
Cc: "Martin K. Petersen" <mkp@kernel.org>
Cc: Alexandre Torgue <alexandre.torgue@st.com>
Cc: ATI Inc <hyu@ati.com>
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Francesco Virlinzi <francesco.virlinzi@st.com>
Cc: Hannes Reinecke <hare@kernel.org>
Cc: Jeff Garzik <jgarzik@pobox.com>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-ide@vger.kernel.org
Cc: Mans Rullgard <mans@mansr.com>
Cc: Mark Miesfeld <mmiesfeld@amcc.com>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Ondrej Zary <linux@zary.sk>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Stefan Roese <sr@denx.de>
Cc: Tejun Heo <tj@kernel.org>
Cc: Viresh Kumar <vireshk@kernel.org>

Lee Jones (9):
  ata: pata_arasan_cf: Use host->private_data in remove, suspend, and
    resume
  ata: pata_arasan_cf: Reinitialise completions and terminate DMA
    synchronously
  ata: sata_dwc_460ex: Release old DMA resources on probe failure
  ata: sata_dwc_460ex: Do not call phy_exit() when phy_init() fails
  ata: libata-sff: Flush dcache page after ATAPI PIO reads
  ata: pata_atiixp: Compare PIO mode index against wanted_pio
  ata: pata_parport: Suppress sysfs bind and unbind attributes
  ata: ahci_st: Resume host if asserting power-down fails during suspend
  ata: libata-core: Iterate all matching libata.force entries per device

 drivers/ata/ahci_st.c                   |  4 ++-
 drivers/ata/libata-core.c               | 41 +++++++++++++++----------
 drivers/ata/libata-sff.c                |  3 ++
 drivers/ata/pata_arasan_cf.c            | 21 ++++++-------
 drivers/ata/pata_atiixp.c               |  2 +-
 drivers/ata/pata_parport/pata_parport.c |  1 +
 drivers/ata/sata_dwc_460ex.c            | 12 ++++++--
 7 files changed, 51 insertions(+), 33 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

