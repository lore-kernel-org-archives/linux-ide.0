Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231700;
	b=NbXf/t5WSr1MqKh21nS+gXxlDfk34wel5UOQ8+YLczjCuCed+6VQwbmj9uyZknY95qzj
	 nn8xl0d8i2G68jNnDRjwysuHeMKt6qhPQVVWz/E8xj0V0/+haHy8TLoAdM/atxHsJ4gN5
	 iIEO9P+yCwJSo8BIlK2dl649OE9u7yZl4+/BSpsQTOS6h7tqwNP6oZ9sZC3ruea2sgiWD
	 B8Z+BG14LI+ENGAweo9RpNkUlwTT6N5cRJhvAX7B73YX/WGbyYCsKWwqkTjvewCHExtUb
	 3u6ARHTb6bzIDNPjmDBT3Qx7gpmU+h/OePnN58t/9U9lgJ4y8SurPfcjgk+U4Z6gWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RSVx3ELsWk9GQjruINPvpscoA/cRDaXF5/o5iEFCTGY=;
	b=t3K0Z6aJ0FObOrh3eI+ROb//Hw0CyCt4dx8zbxVBSDLi5hZRWd1EQBnRUo0t8qx8+k8M
	 JhkvoWFXaTFnj1MS30t3HkZdLyDfzM+Dy0Od1Emp3G9wqR8jJ4Fgl2zDqJXvl+tBM4C9C
	 bzKdjwAtO+UfZKenm4jzOa+mFG1v1O4ywy5vzgSt7wwdhWJhVXrFQJ4uRYSnXC36u8Onf
	 T8BnFvL/PZAEPaAxtjqsoEu86gnQFtQZTHjZR+v/sAQVQd9SR/sPY89ducndxrTnjkg1F
	 qT8wndCha11l/eGETYY7iCjYrXcS1zMmrTlQJ6+vNKZNjkY+B3fy4j25ESGff/Gg/9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVd38lzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94478606A329
	for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 07:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVd38lzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0A861F01563;
	Mon, 14 Dec 2026 07:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231700;
	bh=RSVx3ELsWk9GQjruINPvpscoA/cRDaXF5/o5iEFCTGY=;
	h=From:To:Cc:Subject:Date;
	b=TVd38lzddaA0K2agSSei6C8n1ZDOG7s6IbayKBmEQZL6rPiGdrq1yT2xJdhX2BUzk
	 cm/rUKXjbdW9MwMMopx2l0T0Ng5e0Fd5BpXyUXo0tScy5mu70MlXjbzT8wrGckq0dW
	 yqjW9yV8HLNSiWMvrvCxuIdpALH/7HsnBpnzyr4EcVhC/LGIqxJr8oYmqflc3wEBBQ
	 I3hHmrGAJbHfwqKs+Y9hnD0YyaIciUF0MOHljUv+6AluUN0/QhzD4qjbjXpy+TjX56
	 WzCfZ0Kg6R1ddYmXhAZE0+zubs+12QR91jCAPGETJXsYrCynmTsnYEyM8FPUrO9cjF
	 0r9u/+WnGvTeQ==
From: Damien Le Moal <dlemoal@kernel.org>
To: linux-ide@vger.kernel.org,
	Niklas Cassel <cassel@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>
Subject: [PATCH] ata: pata_arasan_cf: delete include/linux/pata_arasan_cf_data.h
Date: Mon, 14 Dec 2026 16:01:38 +0900
Message-ID: <20261214070138.102229-1-dlemoal@kernel.org>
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

The file include/linux/pata_arasan_cf_data.h defines he data structure
arasan_cf_pdata together with some clock rates and the inline function
set_arasan_cf_pdata(). This inline function is used nowhere and the data
structure and clock rate macros used only in the driver code in
drivers/ata/pata_arasan_cf.c.

Clean this up by moving the data structure definition directly in the
driver file and deleting include/linux/pata_arasan_cf_data.h.

Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/ata/pata_arasan_cf.c        | 24 ++++++++++++++-
 include/linux/pata_arasan_cf_data.h | 47 -----------------------------
 2 files changed, 23 insertions(+), 48 deletions(-)
 delete mode 100644 include/linux/pata_arasan_cf_data.h

diff --git a/drivers/ata/pata_arasan_cf.c b/drivers/ata/pata_arasan_cf.c
index 46c2e691449e..29ff13e38433 100644
--- a/drivers/ata/pata_arasan_cf.c
+++ b/drivers/ata/pata_arasan_cf.c
@@ -27,7 +27,6 @@
 #include <linux/libata.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/pata_arasan_cf_data.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/slab.h>
@@ -177,6 +176,29 @@
 	#define GIRQ_CF		(1)
 	#define GIRQ_XD		(1 << 1)
 
+struct arasan_cf_pdata {
+	u8 cf_if_clk;
+	#define CF_IF_CLK_100M			(0x0)
+	#define CF_IF_CLK_75M			(0x1)
+	#define CF_IF_CLK_66M			(0x2)
+	#define CF_IF_CLK_50M			(0x3)
+	#define CF_IF_CLK_40M			(0x4)
+	#define CF_IF_CLK_33M			(0x5)
+	#define CF_IF_CLK_25M			(0x6)
+	#define CF_IF_CLK_125M			(0x7)
+	#define CF_IF_CLK_150M			(0x8)
+	#define CF_IF_CLK_166M			(0x9)
+	#define CF_IF_CLK_200M			(0xA)
+	/*
+	 * Platform specific incapabilities of CF controller is handled via
+	 * quirks
+	 */
+	u32 quirk;
+	#define CF_BROKEN_PIO			(1)
+	#define CF_BROKEN_MWDMA			(1 << 1)
+	#define CF_BROKEN_UDMA			(1 << 2)
+};
+
 /* Compact Flash Controller Dev Structure */
 struct arasan_cf_dev {
 	/* pointer to ata_host structure */
diff --git a/include/linux/pata_arasan_cf_data.h b/include/linux/pata_arasan_cf_data.h
deleted file mode 100644
index 9fade5dd2e86..000000000000
--- a/include/linux/pata_arasan_cf_data.h
+++ /dev/null
@@ -1,47 +0,0 @@
-/*
- * include/linux/pata_arasan_cf_data.h
- *
- * Arasan Compact Flash host controller platform data header file
- *
- * Copyright (C) 2011 ST Microelectronics
- * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
- */
-
-#ifndef _PATA_ARASAN_CF_DATA_H
-#define _PATA_ARASAN_CF_DATA_H
-
-#include <linux/platform_device.h>
-
-struct arasan_cf_pdata {
-	u8 cf_if_clk;
-	#define CF_IF_CLK_100M			(0x0)
-	#define CF_IF_CLK_75M			(0x1)
-	#define CF_IF_CLK_66M			(0x2)
-	#define CF_IF_CLK_50M			(0x3)
-	#define CF_IF_CLK_40M			(0x4)
-	#define CF_IF_CLK_33M			(0x5)
-	#define CF_IF_CLK_25M			(0x6)
-	#define CF_IF_CLK_125M			(0x7)
-	#define CF_IF_CLK_150M			(0x8)
-	#define CF_IF_CLK_166M			(0x9)
-	#define CF_IF_CLK_200M			(0xA)
-	/*
-	 * Platform specific incapabilities of CF controller is handled via
-	 * quirks
-	 */
-	u32 quirk;
-	#define CF_BROKEN_PIO			(1)
-	#define CF_BROKEN_MWDMA			(1 << 1)
-	#define CF_BROKEN_UDMA			(1 << 2)
-};
-
-static inline void
-set_arasan_cf_pdata(struct platform_device *pdev, struct arasan_cf_pdata *data)
-{
-	pdev->dev.platform_data = data;
-}
-#endif /* _PATA_ARASAN_CF_DATA_H */
-- 
2.56.1

