Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436730;
	b=ZymRopNFTyLXO8vA409rhCk1DrBMDs3NgVD7GBwGhNLjYe4Dtvn7TT3CShyjcu4/WhW+
	 deO+DprHf3sdSLhTK0zcbfYJ+oimvdaSiPchI5V0FbZtLA95rH/4B401duM7jWFG6x5WQ
	 2GPaZ0zqunUmOcHw4bZl3ItSMr9IdKe69WkNkZCdQqV8OhKP8qlyjI5CfSGBClbS8nVVn
	 i/ooWFcsiHNIaislfoKiLsWGfDhVl7TqgBufIfOnCLPQNL0Tdi2NWevgrselkGI5crKIj
	 +MoxRVaI6Aoqln10az47GUD6qPZ4Izg+38DgnWhtX3fUh6w1XOGvUbKbHa4hPeWNU2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+3awnHVgDQJdbK/aKmOGJ9gf6UbnMewgoA8V6g5F2jM=;
	b=BXad8ak6budufLCtO8PhCvkWVObBKZTHBGcU6kpZZx9P8UY84I5YjGBrAuwteP0n7kzd
	 49Z134OXf18Zq4ewtfhSPL1/NQuy5wSUva62G7eppEUsKYiI6k4NfydDEjTWKz3xpTN3m
	 2+9R/ifTgXTzUINxMisQ4NsLwRL/PnGPGRxTE73RGKRxYpMwYD18+xBk5VSfNyB0IAlec
	 Gb/WGnci5osaEGJERlYNcRnHaQUmv+wPhdoypThKBsJ7fWVNu3FsCGiDXAT5ss2oMVDam
	 gGN0SdCZz+Iai7YitySKj8+5Y1Gz5zGxrqXdJGXMUST8srY6nYypsjMVynhvD4hn4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2lxWzex;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDCF606A320;
	Wed, 16 Dec 2026 15:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2lxWzex
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DFB1F00936;
	Wed, 16 Dec 2026 15:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436730;
	bh=+3awnHVgDQJdbK/aKmOGJ9gf6UbnMewgoA8V6g5F2jM=;
	h=From:To:Cc:Subject:Date;
	b=M2lxWzexCd6R5WV6PVsSmPekYKrIuqgync+qxbIqR9mrmFGB78R41sgNOBRU2TQaO
	 r5KS7T0VXSGOZbItwR7rZ/8u/7pzgHRSLnQHEpj9y6daTlFo2CqrQEElzH1FaMMj9g
	 dkDZwmJSVOvc9JwR5nOgkxjCTrZhflR4GCmJMi40VeS1AJbwIfD1lq1GfRKJv615Wg
	 rm7qpEPG5p1LfH87b9BaDlhl0lNzfMxCdj/yLg9ju6Q7fZlWVOcsXeSjBKNHi8jAur
	 y9b/m6jXvPapixnb9M4OUfLencrB2hQJ0X17XnvzrqTIakGiBCl52TYj5IdHkDfCK3
	 R8Qh5/VhRJFqg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Francesco Virlinzi <francesco.virlinzi@st.com>,
	Alexandre Torgue <alexandre.torgue@st.com>,
	Tejun Heo <tj@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-ide@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ata: ahci_st: Resume host if asserting power-down fails during suspend
Date: Wed, 16 Dec 2026 15:58:35 +0000
Message-ID: <20261216155845.2474435-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
ahci_platform_suspend_host() succeeds, the error is returned without
deasserting the power-down reset control or resuming the host.  Because
syscfg_reset_program_hw() writes the power-down bit before polling the
acknowledge bit and does not clear it on timeout, resuming the host
without deasserting drv_data->pwr would leave the controller powered
down and unusable.

Deassert drv_data->pwr before returning when st_ahci_assert_pwrdwn()
fails.  If deassertion succeeds, reconfigure the OOB register (as
st_ahci_resume() does) and call ahci_platform_resume_host(); if
deassertion fails, log the error and return without accessing MMIO on
a powered-down controller.

Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
Closes: https://sashiko.dev/#/bug/linux-56256f75-315b-4a3b-a3e8-41382524c28d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Resent standalone after patches 1-4, 6, 7, and 9 of the original
   nine-patch ATA series were applied to for-7.5 (patch 5 for libata-sff
   dropped as calling flush_dcache_{page,folio}() under ap->lock with
   IRQs disabled is unsafe on ARM VIVT and SMP SH/MIPS)
 - Deassert drv_data->pwr when st_ahci_assert_pwrdwn() fails, check its
   return value before touching MMIO, and call st_ahci_configure_oob()
   prior to ahci_platform_resume_host()
 - Drop Patrice Chotard's v1 Reviewed-by following the code change

 drivers/ata/ahci_st.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/ata/ahci_st.c b/drivers/ata/ahci_st.c
index 7192769311f4..e564c15c1efd 100644
--- a/drivers/ata/ahci_st.c
+++ b/drivers/ata/ahci_st.c
@@ -191,15 +191,25 @@ static int st_ahci_suspend(struct device *dev)
 {
 	struct ata_host *host = dev_get_drvdata(dev);
 	struct ahci_host_priv *hpriv = host->private_data;
-	int err;
+	struct st_ahci_drv_data *drv_data = hpriv->plat_data;
+	int err, ret;
 
 	err = ahci_platform_suspend_host(dev);
 	if (err)
 		return err;
 
 	err = st_ahci_assert_pwrdwn(hpriv, dev);
-	if (err)
+	if (err) {
+		ret = reset_control_deassert(drv_data->pwr);
+		if (ret) {
+			dev_err(dev, "unable to bring out of pwrdwn\n");
+			return err;
+		}
+
+		st_ahci_configure_oob(hpriv->mmio);
+		ahci_platform_resume_host(dev);
 		return err;
+	}
 
 	ahci_platform_disable_resources(hpriv);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

