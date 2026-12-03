Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307111;
	b=tAUq3nfdWilaQkOS1Eg2cTwS8fB/qXh3jImtF6bcYT4Xqbs/aeeqgOPfszPDTWkpGipK
	 pr+x130AvdVPUhzgPL9pjwKf+BmpR3EPLC9PjjMWkR97daZm+nAxKVpC/hFYRTlKM6MFh
	 Tj6oCq+V4RzcGsQ/IGTdoQAhVgN869QAueAuDz+KeuDPxcgbM4YBsJpR8T42mTQc0YhOp
	 CRf2wDI+Q8rzT8o9P6zgWq+1Op+fpD6pODu3zXtarLiKGcLgORUGbc640UvRgYxeIxdVM
	 b0Wih/F8gtze15FFwsGx9BN/lsmssbBtPw0gDpWuN3ktWy3/JT50E2DXV2v9bL25bVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=tE6Ccg9DdwjF0d9q6FBnvWL5eJ0uB9diUvS2zfPrMpc=;
	b=fmZP1xKmoaaWecA4vqONYvyEFsxoOf3Dwmc7Mr7nTD9AWpH3syDyiLARXiyB8rCEbMvW
	 lWGh47O46Ht8t7I72HbI6DNNvbEzOPQYRwZEkC71PPUs4UeK/yBIYkiI7iNg0bMYz+KU9
	 UVgLtokW4ioNsDsq/RXHR6WE5XRVdrBXI9xwv8lY/lmH0dzTenshZlNPxDlblx0UWjSFb
	 iQGkMLpDVVYvwMG0TBp3zJmIm/CGzwgqLly4Q7HH03G9bWw+vPPJ2JPLP0/LIp+6xfNg6
	 I+pyHaRJaXUkMqXxcPOJtvTa/Vm3th57tMAvz4XWcbsxuIeo0No1wDXxRv41YXy8xVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSYdJMkI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861F8606A322;
	Thu,  3 Dec 2026 14:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSYdJMkI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13CC51F00898;
	Thu,  3 Dec 2026 14:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307111;
	bh=tE6Ccg9DdwjF0d9q6FBnvWL5eJ0uB9diUvS2zfPrMpc=;
	h=From:To:Cc:Subject:Date;
	b=VSYdJMkI/mDgdxO+18pbiyyrxlhP5Q/TjCNL0rTJPYfDuU1jYwmhqvSHRE/V1+G89
	 AltXHUeDzWZqIiNv+/DOWY5dg0cV/R2VLTBxr+PG2Et/WfxFjxu1MhUpz/BYWwaumV
	 u1pcNcKEB+H2oaGQhgBYqS4+S/7ZGR8qB7PrAYIR9m4EJY5lGYXvE08yXZ6PPAW25N
	 dyyPg/1wF+9C3WjWzKK0fH9uBW6ee5+25iCNgODF4iUhisNgc83qZ+IdYaCWqWGLxW
	 fknVVYQnaOD07ZLyUaBWOaetlPzwSjHGSr3yCauTi+5vzgBmxREqVM0qux3w8l9kGf
	 cC6XCTeuwRFjw==
From: Niklas Cassel <cassel@kernel.org>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	John Garry <john.garry@linux.dev>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Hannes Reinecke <hare@suse.de>
Cc: keyborad hero <xiaoshifeng521@gmail.com>,
	stable@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	linux-ide@vger.kernel.org
Subject: [PATCH] ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors
Date: Thu,  3 Dec 2026 15:11:41 +0100
Message-ID: <20261203141140.1480089-2-cassel@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2266; i=cassel@kernel.org; h=from:subject; bh=XtLBWQWpUDk3FmHswRSN8147nymWL6LRAdOHZbnsJXM=; b=owGbwMvMwCV2MsVw8cxjvkWMp9WSGLIFK+b8uKtuLXna/CjzniNuCy6ylZmskYpL3Za0vV6+8 vLLmZIcHaUsDGJcDLJiiiy+P1z2F3e7TzmueMcGZg4rE8gQBi5OAZiIyjNGhk0XhAOVtkS2/rl/ eEbYvEPRFX2nGpnsDUru5HAc3td/exYjw+/nxqKe7LHdSX8Z56zdKL9t9e3VibeOPZ3WuOEmR0T Dd24A
X-Developer-Key: i=cassel@kernel.org; a=openpgp; fpr=5ADE635C0E631CBBD5BE065A352FE6582ED9B5DA
Content-Transfer-Encoding: 8bit

Commit 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP") increased
the default max_sectors_kb from 1280 KiB to 4096 KiB.

INTEL SSDSC2KB480G8 with FW rev XCV10120 times out when sending I/Os of
size 4096 KiB:

  ata1.00: exception Emask 0x0 SAct 0x7fdcf806 SErr 0x0 action 0x6 frozen
  ata1.00: failed command: READ FPDMA QUEUED
  ata1.00: cmd 60/00:08:00:70:5c/20:00:01:00:00/40 tag 1 ncq dma 4194304 in
           res ... Emask 0x4 (timeout)
  ata1: hard resetting link

INTEL SSDSC2KG480G8 with the same FW rev has the same problem, and is
already quirked with ATA_QUIRK_MAX_SEC, with value 8191 (sectors).

Instead of adding new entries, extend the existing SSDSC2KG480G8 entries
to also match the SSDSC2KB480G8. The SSDSC2KB480G8 keeps
ATA_QUIRK_ZERO_AFTER_TRIM, which it previously got from the "INTEL*SSD*"
entry.

Reported-by: keyborad hero <xiaoshifeng521@gmail.com>
Closes: https://lore.kernel.org/linux-ide/CA+Yw5V+C-Ok0OHWV-9AfbSf+EejH54Z=0aSQgmmcGKjie5KM6w@mail.gmail.com/
Fixes: 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP")
Cc: stable@vger.kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 drivers/ata/libata-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index d234c83e0463..cf574da88c7d 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4203,7 +4203,7 @@ static const struct ata_dev_quirk_value __ata_dev_max_sec_quirks[] = {
 	{ "LITEON CX1-JB*-HP",		NULL,		1024 },
 	{ "LITEON EP1-*",		NULL,		1024 },
 	{ "DELLBOSS VD",		"MV.R00-0",	8191 },
-	{ "INTEL SSDSC2KG480G8",	"XCV10120",	8191 },
+	{ "INTEL SSDSC2K[BG]480G8",	"XCV10120",	8191 },
 	{ "INTEL SSDSCKKB240G8",	"XC311102",	8191 },
 	{ },
 };
@@ -4472,7 +4472,7 @@ static const struct ata_dev_quirks_entry __ata_dev_quirks[] = {
 
 	{ "Micron*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
 	{ "Crucial*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
-	{ "INTEL SSDSC2KG480G8", "XCV10120",	ATA_QUIRK_ZERO_AFTER_TRIM |
+	{ "INTEL SSDSC2K[BG]480G8", "XCV10120",	ATA_QUIRK_ZERO_AFTER_TRIM |
 						ATA_QUIRK_MAX_SEC },
 	{ "INTEL*SSDSC2CT*",		NULL,	ATA_QUIRK_ZERO_AFTER_TRIM |
 						ATA_QUIRK_NO_FUA },
-- 
2.56.1

