Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222825;
	b=dEziD+bGRKWJG8Xfaw1lAsk6HikvQx1jBVj6HZnu3ANl0D0vflRLOzNlZP7J8/QKodgo
	 DTgwcex65Qs0aJbBE6ovYiTnyi0W+qNf4W/+YLXH2Fdf66N0/7R2NwkdBxygjPakX88QO
	 80b8StrPRnOyfvlev0j5sqL35ArtmAC/sY0Hb59xkBdbWsuSty7WSrAqKBdmPTD3hnr4A
	 WslTYpLy4YxNk0owcBfY8HxzleMaq71e9z8QuPCvloHG5ua4TbkbZqoDoKfPHWLlJ03Kw
	 oBxb6PTh+oaVVCuwHSqmh9WMb1vOaO5KI2XHOA/u52dJQowrjJokYlpvBChptkYnEnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+HNaLF6h+3PffdlCkSi0EPro7xDPy/rzUACDB/tYRDA=;
	b=Sj99971zSCFxyKttEmPUxymwIAGliJW9nQGRRz38qZTLrjanJuVfgMd/lCcVl4/lgqsD
	 CFDe/JOJiMa39GdJI5KDkqid0kxuhJq9Us4DMF93KP1Wvl9BQtsrSi8QSUE4ObWyigvDb
	 O2nD+uhh+NlU25i0PU7FaUE+zr7SPc81/8miOKxzfI+UDOYV24vl1QOy9PCHTxwvOgiKh
	 8l8Xy3w7MHlTOFip6z/dg69X2GX7rVOiz2oIOU3VqJhBAurNdd7lOGEEyFshavWda/3Cq
	 Y6vxiUGHNHh9PyNnRAQyvNhkfVc/3MyZkgtfbq6jEOIITo6F+m6ASCxWA6KsDgSfcLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="iU/pQsuO";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D1C606A31D
	for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 04:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iU/pQsuO
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f402a5e13bso20256805ad.0
        for <linux-ide@vger.kernel.org>; Sun, 13 Dec 2026 20:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797222824; x=1797827624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+HNaLF6h+3PffdlCkSi0EPro7xDPy/rzUACDB/tYRDA=;
        b=iU/pQsuO/GuhoL04MruF8kGWXod3Y/D1TMM4kxdVUxF1KGcKDhlO/v2OwO3kBmjHfZ
         CFFWkuKJkPlRURNZ96Ouz9lVdSLhrYduDQ2+KqRCxvLHiJOaQFW1UB7OWe6udsohEFT6
         rgk2jw91UUmfRXDxdL2rSaz6bhhF1K/ctjg9DgGYSme7XKEACqA4qB7TJ8tXDsQ+C42p
         ErK+vL3pbp9rUCpcNtWA1BEHA4YbTkQlN6v8eiD2Q6C2FwiIJRs/wVfsbhncO6dHdff9
         clbZG31X/WBQqsNGZQo0Iq+9F/6gLiBeai/4SghxDNCVetDn1M3zIPaparWEXdxrCy2o
         mO6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222824; x=1797827624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HNaLF6h+3PffdlCkSi0EPro7xDPy/rzUACDB/tYRDA=;
        b=HKGedlKthwJxUD3J2k2KxE/TjbM6ElNHnBLLtVgyRxuUOR+ylWzWSCbuNTcy3F4p+d
         3XS78al8OuYdZzqqi+S9/0HoD3PkPtrwHyAtC2xXIOkLU0jvXRHLfhQMfzApOmo4fD6C
         9hFxj2X5JkcGPeTWFL3sAg6ayTwESt6o7oJNguKENQadPOaPwBL3Qxj1PWlVMNV7WHny
         eP+u4PvHRmHJvpdxQ6u54GzfF7VA/NKIjBK9dwJh5+Jp+VcdcWlZq2Zasx3mU4W1zH+6
         1SLN6TAjFeGFpvfHGN5uiKFfrQUwYX5KOSHVtAeDZ2n4YH+TyKIekurc2PDwq+I2FQPl
         yhNg==
X-Forwarded-Encrypted: i=1; AL+hErGoYoCowWk1jmdubtLZDhxfyZwX47MyrdhcLMkklRG416jxD92QqhFzHejntM6Ou81vPgKMCchDM28=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3+J1Jq/05vlusDdL0CKo4cISTufWtP/Y/YE+xe2ZZwJmGy4Q7
	rhmRvv7zSco2A7vhOLXChzJh3ND52KL/RPMKv7HEpnwZr6FAmV+YM9Big32joQnNy1EVLvBAdL3
	rj/t4xsw=
X-Gm-Gg: AZFdTZde9XB1WtA+OGgkTF7xP2y3xxOS6znn6DzF4R3XIA7JK94vbGQ2WpkH+f72ifA
	gHfQKvp26ZlhbsErp8z4iE1kV6Rjk7Yt/WWXs0r/4pAZ+idryKlqGKwWAL4puPqXgzjb/rJO2aT
	1BHDY3F5H6YnEWaqvsXRuIsWiqutCeQKUbXMUUzTdXR/Fy+9E5x7jW0vH03pWY2M4OvDpSKbaxH
	aGZQm/CMPztEZgLh0Jf63w1aHbzwu8C+OEEFxJ5gG2ToQfuuKF4CJ9Ll0+OI27cFzMtyxOZGG9I
	FijRTqlRABhZFF4i+tyOSp9muKLMueCye23KmcKkVliSXL5Wt7WDSeuHaQfkqkeeopGw1C+7k8d
	xaBNUVSOJvZGwdR+1Uh87dmvld1OzZmv5tVjTVLJvc7UW5aPn4xr+nNkZrAHb5diw5zjLu29wlU
	rWNN9M7l6s77rhg/Kp/vWOglqaq1Le4vitwcVDODxVmsGhpqFlWcVnOL1wRzm6474m9amUwfZfs
	kUFa5Pp4SYnn6uVOR/+7nspi1N31k08Bfjfy9Ilu278O7Ez655NJ8vgU0gJRNvyUjPfo14TnQ0k
	LmVgBgM/hqqAXjLCf2WqluqqIEvsGgHPzBPu7qiyk6myhVo2ROs=
X-Received: by 2002:a17:903:2b04:b0:2ef:e500:3aa0 with SMTP id d9443c01a7336-2f4a8e49e39mr39289675ad.0.1797222823860;
        Sun, 13 Dec 2026 20:33:43 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61372sm29864915ad.7.2026.12.13.20.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:33:43 -0800 (PST)
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>,
	linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS: Drop Viresh Kumar from pata_arasan_cf
Date: Mon, 14 Dec 2026 10:03:37 +0530
Message-ID: <130309a81e538de49b72cebf0776eda1e70e8725.1797222648.git.viresh.kumar@linaro.org>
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
driver. Remove myself from the maintainer list and mark the entry as
Orphan.

Signed-off-by: Viresh Kumar <viresh.kumar@linaro.org>
---
 MAINTAINERS | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..95f8ba3cbec1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15216,9 +15216,8 @@ T:	git git://linuxtv.org/mkrufky/tuners.git
 F:	drivers/media/dvb-frontends/lgdt3305.*
 
 LIBATA PATA ARASAN COMPACT FLASH CONTROLLER
-M:	Viresh Kumar <vireshk@kernel.org>
 L:	linux-ide@vger.kernel.org
-S:	Maintained
+S:	Orphan
 F:	drivers/ata/pata_arasan_cf.c
 F:	include/linux/pata_arasan_cf_data.h
 
-- 
2.53.0

