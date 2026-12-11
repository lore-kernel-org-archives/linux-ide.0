Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974415;
	b=UCeOj974pAu3rJHh/XOGiitl/A7nWRgtrUPg76lQPjx+ijbj2w7h8JsDKPyjtgDLItkX
	 a4WmbycU6T1gqCCAKgusKwpPIS7qLBwDsE1oTlG+qBjuSTSgovUR034HN1dOehPUNqzbo
	 X6sKGR5RVJx9m4KWa9srckodidLeLV6r8ujq3wH3FAJrh8PxwIGLpWBrNm1CHlVJ8SwUj
	 11yZ96DnRaLnyewKi3Q3HKyXNDoZ0jR5rRzNUoSKMIRhib5IbwutSECI7Iw3vvc5NB3gM
	 TYSsOKHdVCdCcItjBfNdXijFcLgCmJPDWFxXtaPUT6r7jKBrxx2oTYmrOj/vNLW7AdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R0Yov9PR/J6nAusCUo6ZPBy4z1cPFOLlxAiAdWhCQhA=;
	b=zsK3LF91ZYF/jI5iA6yD226ExKqJAvqEf9O2kdU1SmgUydEo0Ar7bkRV6I0eCRNW6Nyg
	 tCZjkSR6naz1QhfaP2DXbg47jhRCplAmvXR+jyWi7bZul8bLxonm57JZzUP2sn7RIK13U
	 yJpVnLSIG1/A3cOG/CdBoVhbl9m0qggV/n9ju4rfFgpcJ0v0n2d3esiCNfkIS+YLvofr3
	 eXvogFu3nkubWQsAAC2xD0rluYyggWqijK8P7EnMp3dwI0knMh3W8IU1QMaM0y4P3wRtR
	 Ya5xzoTaNbOdbANnyEy6qPD4dgEyUpguU3DYd1wrEbADDfaik72uRfLkqAvdBpBcdxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N92BGKPH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C549C606A32E
	for <linux-ide@vger.kernel.org>; Fri, 11 Dec 2026 07:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N92BGKPH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AF501F00A12;
	Fri, 11 Dec 2026 07:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974415;
	bh=R0Yov9PR/J6nAusCUo6ZPBy4z1cPFOLlxAiAdWhCQhA=;
	h=From:To:Cc:Subject:Date;
	b=N92BGKPH1CTZAi7bURWIHO7bz3B/iGZQXTUFFsGK+h1oOuIap4Udi/vY8u3zBLBE2
	 +2KfI/GHeT1Bea57nftsMeJq3l7KjiYTkZNXC+mbT7DQRMGLmzi7rt05VrFe9Cg10u
	 UOt/+xd4xwZKRWrOkBJLxwWo1RVpIHQSSvIEVqlZdl7aJvIpnGdqqsccEf/St7ceda
	 cSJ0UHM+pM9BoYoSQfEpd5uOoqLs59qf+YnJ40St1E3vKOh9SewCmOrSODK4R68n4V
	 AKrk2y6h4U3b1dJ/D9DU4AWCKY1A5lnm5vIhx5tCrLJ5y4sH4celthDnn7bClwmjgI
	 ozSnRPjx3uofg==
From: Niklas Cassel <cassel@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	linux-ide@vger.kernel.org
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Subject: [GIT PULL] ata fix for 7.4-rc7
Date: Fri, 11 Dec 2026 08:33:29 +0100
Message-ID: <20261211073329.577005-1-cassel@kernel.org>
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

Linus,

The following changes since commit eca06bf5923526338291ef62501b359596d2ac9d:

  ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F (2026-11-27 09:22:00 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/libata/linux tags/ata-7.4-rc7

for you to fetch changes up to 948b5510768d82e9578ffcc7ecd1817c42c665a4:

  ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors (2026-12-07 13:25:27 +0100)

----------------------------------------------------------------
ata fix for 7.4-rc7

 - Limit max_sectors to 8191 on the INTEL SSDSC2KB480G8 SSD to avoid
   NCQ command timeouts (me)

----------------------------------------------------------------
Niklas Cassel (1):
      ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors

 drivers/ata/libata-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
