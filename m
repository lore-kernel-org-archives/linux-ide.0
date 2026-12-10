Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893707;
	b=cVf2yiWuXtYD6V9JfLWrkqP0aufVjAEI6+G36haZv7jDHGPHlUlOe2o5knJLwMYwPk7z
	 3l3vHAuzSFOkEsJsBHvm8WNac9FUWG82v+F/qH/oYtWJHU3nBwPNAaBADYYm1IfYe4Eo2
	 S7gcS6kQxh6a8NFH6006WGZTLFQREtNJHY4zuoGFnJKCx0f8jnRZmNf6cU2rHg+3MWIJ9
	 pfIwnobiydyiehhklQ8oEVJ+ixiKcg1smhCrUIXxB9x3qtTlQC0E2lZpZioNEUoqlZyb7
	 T5XGKttJzcywWxrJxhT/mt1lZt7ViWVOP3btyzdwow9OLO6u15ofKBeKvopPAGKjPag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893707;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OMkl3R/4/WemGO69FQeRhQhScJaRxG0ddaWobQkHR4M=;
	b=yWLo9KAA8h+2yvJGYrU1QOFu2e/XkIRSC2tuE4OzpElys33e49x3xh2Yaw2eJmwQ64HV
	 mE62IFEcE9sBy9rjtpMJpFLKkbV+WOr0KZ8XC5sraZA6k6gq87Gp/icK67cgfOJZdHLDt
	 I1Kqy9pqxqwu0XJDwjMlSMqbVv74onn3uEmaELEW+Mdltf7tcfFoad4MdXA5wP/WjPzhG
	 1pmF29GzFcrlYPXu5RM8tvSD+tUwezoW31X0Wy79zG3HdCOTHN0fbWyqyink01HKZKtQ5
	 nEjIyGaQu0kYDWdYLkeMgnA+mxA4q/5C1GG16q1/bjPEwTT5oyf2Xe49YsCnTOQuUDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b="HmP+4/Of";
	arc=none smtp.remote-ip=93.77.172.66
Received: from forward102e.mail.yandex.net (forward102e.mail.yandex.net [93.77.172.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5477F606A31A
	for <linux-ide@vger.kernel.org>; Thu, 10 Dec 2026 09:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5477F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=HmP+4/Of
Received: from mail-nwsmtp-smtp-production-main-38 (mail-nwsmtp-smtp-production-main-38.yp-c.yandex.net)
	by forward102e.mail.yandex.net (postfix) with ESMTPS id E2A5E801A7;
	Thu, 10 Dec 2026 12:08:15 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-38 with ESMTPSA id C8P2hp7acKo0-nkf1cYbw;
	Thu, 10 Dec 2026 12:08:15 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796893695; bh=OMkl3R/4/WemGO69FQeRhQhScJaRxG0ddaWobQkHR4M=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=HmP+4/Of1a7/swHIqeXfDN47t2ZA4KPu10oXAG/FaxBm5DFi9doGeIfYVVjUrIOUU
	 l+4zcv6W4cHH7RpiI2xXjXDPt0LC5GjkjFnYUfF8QiCo2uuJENi67WLVItqh4a6nKw
	 KXbxAx2np3j2zY66T87dBoKpF9FDpvIOjBb1roZM=
Authentication-Results: mail-nwsmtp-smtp-production-main-38; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] ata: cleanup struct ata_queued_cmd
Date: Thu, 10 Dec 2026 12:08:08 +0300
Message-ID: <20261210090808.1941569-1-dmantipov@yandex.ru>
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

Since the last user of 'sgent' field goes away in commit ff8072d589dc
("ata: libata: remove references to non-existing error_handler()"),
remove this leftover from 'struct ata_queued_cmd'. Alongside with
converting 'flags' to 'unsigned int' (which is pretty enough to hold
all existing ATA_QCFLAG values), this shrinks 'struct ata_queued_cmd'
by 40 bytes (including implicit 4-byte padding as noticed by pahole).

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
Note: briefly tested with 'make allmodconfig' only.
---
 include/linux/libata.h | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/include/linux/libata.h b/include/linux/libata.h
index 3bd74d79f812..ecca919859d2 100644
--- a/include/linux/libata.h
+++ b/include/linux/libata.h
@@ -654,7 +654,7 @@ struct ata_queued_cmd {
 	struct ata_taskfile	tf;
 	u8			cdb[ATAPI_CDB_LEN];
 
-	unsigned long		flags;		/* ATA_QCFLAG_xxx */
+	unsigned int		flags;		/* ATA_QCFLAG_xxx */
 	unsigned int		tag;		/* libata core tag */
 	unsigned int		hw_tag;		/* driver tag */
 	unsigned int		n_elem;
@@ -668,8 +668,6 @@ struct ata_queued_cmd {
 	unsigned int		extrabytes;
 	unsigned int		curbytes;
 
-	struct scatterlist	sgent;
-
 	struct scatterlist	*sg;
 
 	struct scatterlist	*cursg;
-- 
2.56.1

