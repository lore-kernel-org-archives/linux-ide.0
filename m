Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223443;
	b=ZwBkG+LAXS+bbAusFULOw/WdJpclEhMcLPslTZMTNJd+9p2yEL098FmpGrJVa8l3TR5K
	 ouPDo1/KI8jUtHOg2QsZ78O0uYgoEnZ+XfqfX+RmchKfCd3ufGBbyk9henK6XvF5pgTNm
	 z4STPINqyvyVTJvPrnljX08zHaD9y0xDR7/ZEO9mqr/8NbMrzjmN/tWlkoIxAoich4v69
	 8PaW9NbQCjsjvm/aYVpwPebSdB4fc/6OMl9dSi49REX7fFLEwX55rjCYOJzIL2A8j99S2
	 V1GuPwBTY03vPp+qusKVAlF2FuCMGVTI6TnVBxjpDN6hVT+EA3Lz3q6OZEfzlAW3fyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0UnAjUTz/icWoqUnNr1sP9dUoYFC+Inr23hCb3Kl4/8=;
	b=neHM78akTm4xwQsOKZlZMkaoV/LULSHAkbPndJdSfMG6abf7YEjtlilTV/SQOJZSTWeh
	 wMXt+8TMWDHziLznzlgjbw3UNOUSUurwffyCNlPKpOCiaIwKqPHcHxELqD5jHU/G7wnij
	 1AAKpziSlGpWAZ/k/sPJJ8mAPSaqxvwhTZqpAmVzTcSwIysLzWr+vuwJFc5LucnSkl9TL
	 1ojL6v9B5awUKPuZcDCcgGbqTH2x4I5g631Q5tmkxOThYdWzWqVwAfa5NBxz1qQyMJlPd
	 XnVgbZMbltrMeD9FkVty5Ab6XULfeB29p9DN5qbb93Rac6U0QAkdRYNl8OpnlST2WNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X7Yc9PHN;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C299B606A327
	for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 04:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C299B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X7Yc9PHN
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1525052a1so947465a12.2
        for <linux-ide@vger.kernel.org>; Sun, 13 Dec 2026 20:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797223442; x=1797828242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0UnAjUTz/icWoqUnNr1sP9dUoYFC+Inr23hCb3Kl4/8=;
        b=X7Yc9PHNmevgwUminHPsidUnxX4B4GyzYxUctNEJ6EhVcTUiM2JHTYQ7KNhEoDygQG
         gSVkJBlRneUU4XFZnc4zYCU8tgqCtxpM6jPCZ5c2xtfErMDUT1bNvweffTmaDO9tosYQ
         TqVO9G7NSiAJgqCcEFcZ4eH5GUKlxftsjjMUTNHzdxWtfQqp17fy0It4mY38a6qAcMVn
         8BZV5KZSsey0Q4WlxWrA0SGRo+RMpbsesnatdL/XMxwpHMRkgHLJNFnKQXOoEPotfw8l
         8H0pDAz5fh/Bgkm5kli9TW3MQ28EJ4YOq1x1GeHugWrRp1/EJohSJ+cFytQakGKgIdwF
         TC2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223442; x=1797828242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UnAjUTz/icWoqUnNr1sP9dUoYFC+Inr23hCb3Kl4/8=;
        b=XisVakpM1uzfDN/jcbdQvenD5XzrzoBVfNVRJ3yKC7DnP7gmvrSEJKlx9av9IIFV0i
         sEyCYDpmGdBAb1jQkNa8wNmOQc76dfYxEP3IZD0pSBniWA25AAxxOdf4Lpy5qt7GGj26
         Zz14mb3mz8bWrNjbaQrVftTncqo4cTTCMJ1p73UaBq6xQTrQYSUu2LV/wYWK5eV9oWTi
         jCFek30TjVZh2dcmhxWXj5eiQA6WrlTe7EgHOPzCoVfNw+4QtAsgt2D67R2AlRxrlP9x
         zfQizV3tjZgGxvJJ9QhCGF7HjAhcwFWdssCjmG29Gygv2Mv7MMsv4GBjrbXto0BkQcmM
         sAMQ==
X-Forwarded-Encrypted: i=1; AL+hErEUPSGI8mTP3bSxMAyNopVJLcJIcy4iP16w8unDiJn/Z/LlP+X8okYsa3MlQqo0ubt3z9NLrGG9/bE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pc/cI7B0UhTAdCm6q9XBC72vPyrqIcp04hif2sKmMsN436sin
	Erlp2tGILcSEprWmcN28B+snD+ey+UGq/q2wrYzi7CrVc1BaaF78cdaUqykEtxmQqpI=
X-Gm-Gg: AZFdTZdyGKgAJAjcSYejgdextlgeX9HElK8sxUmsAanMrEh62AqYTpzB2ywasPewXGk
	/Jv8zhvu8BWwi0eLcTGF0CtF4BEi8LPm6efCIvc/blP/xaJ70Je+tNBo6FtI4AzEbZVhkjP3zbe
	jtjk4imJcvB5V3rEgMENyCpOwWGTzYAg7fDadjw5cT8JtsAxPj30l6jfGVX+Be/sgMmzYXu4yvP
	CddzRYSE3TOX0pV8NdyLemjdOyDH5dmA3u/4RtL5+NnIjbPmmAGs7dhXPKnWMVSASRl1Dw79gRZ
	ia4H2ZumHhfSqJ8LE4FhwEponOEb3MTTMVJ2NfRDbPHa463DSEQEKmSVmQmPFLM/WbStSZhkgXZ
	qpXU5jBt761gPKn2mcSfT60Jk/NHxGI5yqEJRq3kPppogdMkJy8V+awW/9NqPQ8kDeLM/D7ev2f
	+d8PscPAL8pYsmMvje0kK6JJ8W/pgvNNQp8FKFL+gLYCZigge2UQf5wdsB/1bgnIVOO9F2AbGvV
	ldLZLnqVKXXj5lOo1r28RvDcJ3ErwKTADXMEdvLFE9A61IT+e4FdO0rNQJiciEOkCadr3oCPnN2
	X1pzAYPM3tdY8SCUHSpx50ySIEGDkw==
X-Received: by 2002:a05:6a21:e113:b0:425:b22e:f0ce with SMTP id adf61e73a8af0-425b22ef775mr499131637.32.1797223441849;
        Sun, 13 Dec 2026 20:44:01 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcda97sm2186571a12.10.2026.12.13.20.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:44:01 -0800 (PST)
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>,
	linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH V2] MAINTAINERS: Drop entry for pata_arasan_cf
Date: Mon, 14 Dec 2026 10:13:56 +0530
Message-ID: <31c43a37e5ad6a9cc0544c4c60c2d478a883d363.1797223386.git.viresh.kumar@linaro.org>
X-Mailer: git-send-email 2.53.0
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

I no longer have access to the hardware or time to maintain this
driver. Drop the entry for pata_arasan_cf.

Signed-off-by: Viresh Kumar <viresh.kumar@linaro.org>
---
V2: Drop the entry itself and add .h to libata.

 MAINTAINERS | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..6ac0e8c9b935 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15215,13 +15215,6 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 T:	git git://linuxtv.org/mkrufky/tuners.git
 F:	drivers/media/dvb-frontends/lgdt3305.*
 
-LIBATA PATA ARASAN COMPACT FLASH CONTROLLER
-M:	Viresh Kumar <vireshk@kernel.org>
-L:	linux-ide@vger.kernel.org
-S:	Maintained
-F:	drivers/ata/pata_arasan_cf.c
-F:	include/linux/pata_arasan_cf_data.h
-
 LIBATA PATA FARADAY FTIDE010 AND GEMINI SATA BRIDGE DRIVERS
 M:	Linus Walleij <linusw@kernel.org>
 L:	linux-ide@vger.kernel.org
@@ -15255,6 +15248,7 @@ F:	Documentation/devicetree/bindings/ata/
 F:	drivers/ata/
 F:	include/linux/ata.h
 F:	include/linux/libata.h
+F:	include/linux/pata_arasan_cf_data.h
 
 LIBETH COMMON ETHERNET LIBRARY
 M:	Alexander Lobakin <aleksander.lobakin@intel.com>
-- 
2.53.0

