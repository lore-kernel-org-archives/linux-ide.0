Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989244;
	b=mhRlwXjfK1kE/tk6AgWU3OaN+NPM/MEBNmAd0STwkGRqqkSRmiBHkkX5CYt/AnJoFLFF
	 m7jUMxt+SEViworO2sL/OqxnJyFW2fpw902BTxOdmJXxm6yrfthEo5k5wyhQXQHx3Vwae
	 CIBJ0wgPghOBsIEeNDWwhfneC96JlFH3oGw/O/5f53otj8L8kHXvTBPK3KGdL+9f/5/rw
	 OcdaYWPTIRPWrf5L9tR9hL3qX8WuW5xkLuokTvJwP5lL3h4zCVyw4usMhFDUsET2YQxSw
	 MlS3xStMUg9pt3AX4KhECNXeUCqzfuWKWreuLShcIw22tvt2hzxj+rCYrn/kNb4crZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=exPDPNk2HGTR7VGvWjBSb0yYqbxpHVcT+teZ5U49R40=;
	b=Y4jv5BaAaMAcz5oNAEfNbkzMEGwhmiMJJF6H2O9KfTbXSQRCDUYUePEwD/LCdCAsn0Gy
	 RhPRGr1VJ60JHVPxNUYcRIN5ZJjAnHLInhWLcciYKd6WnkFQtnu92S3n2IHpy2XPeni8a
	 eCMbRd4dggX1J0XKzIeU345T32LjYAUmkG8+KL6rH8roeWNZi/JNp+dcSXWOoRvrtCCIn
	 H/ioV070L2dqshHwD0W2bydavdm0irmPOIJKlw0Kf2dcZ8Yk0LkhcXrhg49iwEqWfGh6W
	 x02T58HUoXFe23NeNiHOhLeKFz+XprPsd0Pkruhn3dajI/jMm84E5dQaXG6RNyqu2RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VMBkU/t3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F91606A32F;
	Fri, 11 Dec 2026 11:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMBkU/t3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC951F00A04;
	Fri, 11 Dec 2026 11:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989243;
	bh=exPDPNk2HGTR7VGvWjBSb0yYqbxpHVcT+teZ5U49R40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMBkU/t39O3AJ3gVdNnp/OJP+ub+32pkvca20p0GFxJlOW8tGsVa4ohv/Ao3HQO7x
	 M0+19+4VmrvIUGHEHH5TlHJ2tbU2HY7A5WR7xnGDRq4yy2fpS9pXbeOZh+rw+Gi/Jh
	 HWmn3ZoTlUaNj9SaRssgFR7QZzhOXgv1G5LOOgS31pYEQ2NUlzB7SFi2cWwEnM+tt+
	 xBl8J2C4K8OeN1puEF78mrxxnS64SH0FEhdl1AByhs9X1s2wuf+p10VIXZ2nTHscqV
	 STZuXLajSuMANG9AS04PFzBaeVo+GfxOOjnFeuk9TuKfem250McdHwkzORzZ6QMoxF
	 Fqf+aGT3W/QpQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-ide@vger.kernel.org
Subject: [PATCH 9/9] ata: libata-core: Iterate all matching libata.force entries per device
Date: Fri, 11 Dec 2026 11:40:20 +0000
Message-ID: <20261211114020.3542807-10-lee@kernel.org>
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

ata_force_get_fe_for_dev() returns only the first ata_force_tbl entry
matching a device's port and device number.  When multiple
comma-separated libata.force parameters apply to the same device,
ata_force_quirks() and ata_dev_get_max_sec_quirk_value() inspect only
the first entry and silently ignore all subsequent quirk or max_sec
overrides.

Pass an index cursor to ata_force_get_fe_for_dev() so callers iterate
through every matching entry in ata_force_tbl.

Fixes: 873abd72b8b5 ("ata: libata: Add ata_force_get_fe_for_dev() helper")
Closes: https://sashiko.dev/#/bug/linux-1748ca30-c90a-4890-b35b-2e821c01dd90
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-ide@vger.kernel.org

 drivers/ata/libata-core.c | 41 +++++++++++++++++++++++----------------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index 6e5d8b0061cf..ff3289c9fba9 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -488,19 +488,18 @@ static void ata_force_xfermask(struct ata_device *dev)
 }
 
 static const struct ata_force_ent *
-ata_force_get_fe_for_dev(struct ata_device *dev)
+ata_force_get_fe_for_dev(struct ata_device *dev, int *idx)
 {
 	const struct ata_force_ent *fe;
 	int devno = dev->link->pmp + dev->devno;
 	int alt_devno = devno;
-	int i;
 
 	/* allow n.15/16 for devices attached to host port */
 	if (ata_is_host_link(dev->link))
 		alt_devno += 15;
 
-	for (i = 0; i < ata_force_tbl_size; i++) {
-		fe = &ata_force_tbl[i];
+	for (; *idx < ata_force_tbl_size; (*idx)++) {
+		fe = &ata_force_tbl[*idx];
 		if (fe->port != -1 && fe->port != dev->link->ap->print_id)
 			continue;
 
@@ -508,6 +507,7 @@ ata_force_get_fe_for_dev(struct ata_device *dev)
 		    fe->device != alt_devno)
 			continue;
 
+		(*idx)++;
 		return fe;
 	}
 
@@ -527,19 +527,19 @@ ata_force_get_fe_for_dev(struct ata_device *dev)
  */
 static void ata_force_quirks(struct ata_device *dev)
 {
-	const struct ata_force_ent *fe = ata_force_get_fe_for_dev(dev);
+	const struct ata_force_ent *fe;
+	int idx = 0;
 
-	if (!fe)
-		return;
+	while ((fe = ata_force_get_fe_for_dev(dev, &idx))) {
+		if (!(~dev->quirks & fe->param.quirk_on) &&
+		    !(dev->quirks & fe->param.quirk_off))
+			continue;
 
-	if (!(~dev->quirks & fe->param.quirk_on) &&
-	    !(dev->quirks & fe->param.quirk_off))
-		return;
+		dev->quirks |= fe->param.quirk_on;
+		dev->quirks &= ~fe->param.quirk_off;
 
-	dev->quirks |= fe->param.quirk_on;
-	dev->quirks &= ~fe->param.quirk_off;
-
-	ata_dev_notice(dev, "FORCE: modified (%s)\n", fe->param.name);
+		ata_dev_notice(dev, "FORCE: modified (%s)\n", fe->param.name);
+	}
 }
 #else
 static inline void ata_force_pflags(struct ata_port *ap) { }
@@ -4559,9 +4559,16 @@ static u64 ata_dev_get_max_sec_quirk_value(struct ata_device *dev)
 	u64 val = 0;
 
 #ifdef CONFIG_ATA_FORCE
-	const struct ata_force_ent *fe = ata_force_get_fe_for_dev(dev);
-	if (fe && (fe->param.quirk_on & ATA_QUIRK_MAX_SEC) && fe->param.value)
-		val = fe->param.value;
+	{
+		const struct ata_force_ent *fe;
+		int idx = 0;
+
+		while ((fe = ata_force_get_fe_for_dev(dev, &idx))) {
+			if ((fe->param.quirk_on & ATA_QUIRK_MAX_SEC) &&
+			    fe->param.value)
+				val = fe->param.value;
+		}
+	}
 #endif
 	if (val)
 		goto out;
-- 
2.56.1.987.g2ec0ab4260-goog

