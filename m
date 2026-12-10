Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905388;
	b=01oouS6j9yVC1L2mniFB0Vwbfvw6V9V6/MxcnevPSag9g9OtcP8/+C3M2oaf5AFwoe3T
	 ieSkMfxLCE61fV+xelqBQliMObKmh3AVHgULPtIDSXyZFJ5E5C0PxAiR1tX13Apdi+4Pu
	 7fxrop4+893kSYde8EM43kA6TRT0KO+U7hKYZD7FibvmhTm6Gvx1Lg5fg25Vv20xWnws5
	 OLrcli7mwc3He+an8WaVqCNxqSlmpzr3juUdUOdPIsDJcZUg2iLQgr7mwxtovJteTjGjA
	 T113Sq5+zq4tzho7LGvGcs7Zes0rXk6cRaZj/ptelwkFr2HTPNqfLo1k3kKZOuOqfrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905388;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pk+3V76atUleYL4PvFG1xGa8X28mRJ+QBboAKvz8/hw=;
	b=wujk7PrfA+Q69RaabHHnlaQmdtxPGZnBq/+3CUsRkSEek3y9Kcdi2/fcWb3F9CRj+Q6n
	 9o+iwOzCL21nX0qblkn2yk8dvl63qSo0qgPURZZNMMOGh52Masb/dL6DnZvT5Kwvmx3cp
	 T/b/a/eh+qdhEEGrrbYdZ4WB3tHUVqqM4J/ndo3WNCVv80QN53uHrCVuEbZc2k8rJaC1D
	 fjKWh6woEYW18Zd0ZQ9Jwa1ajImHCNfHD1eaDs0sbNb8uUNGJd3jqfqS6Hn/kaFAGlqrZ
	 G0gSIDrzR9ceOp6AXx/QAXi4yxaQcvrom/+csEIJXTlfqHkKHc/cC7+6uxqP+qTgUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=dYncaCGd;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A2C606A327
	for <linux-ide@vger.kernel.org>; Thu, 10 Dec 2026 12:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A2C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=dYncaCGd
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 1CD2D240101
	for <linux-ide@vger.kernel.org>; Thu, 10 Dec 2026 13:23:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796905385;
	bh=pk+3V76atUleYL4PvFG1xGa8X28mRJ+QBboAKvz8/hw=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=dYncaCGd8p6fYwu+Bxrbwc+jp+qR8t/gIXbWUJQhGrS8uQQy8ZTQiaLmU4jOpo88e
	 cTCt5+76c5VYcsLeTJd53BaS9Dh8qDE4r/YIKNiqkrAgkXeH1M6W1BjZQNgXO7gUMN
	 jCFrw82gqa4dcCVdWMHxkLcK4Z5hd+kLurQM2gxLGQOAvafhFV6B3piNqMEW00Dqdf
	 lQJwLL3Z864LyctDexUNDykTQu7HmwyGFOtyGBSWDsaZbH6sMWY6UAefTD8imIqRrT
	 RFBKSZx8uSDWl8e+WRPRyGnJF523x/hXnJi4XnIwGZLqkrcNvKrUiXCisdBILfnVQI
	 6HEo4rAqa/cIQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jlX0j5Zrfz9rxS;
	Thu, 10 Dec 2026 13:23:01 +0100 (CET)
Date: Thu, 10 Dec 2026 12:23:04 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: Laurence Oberman <loberman@redhat.com>
CC: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev,
 Johnathan Chan <johnathanc@novasilicon.dev>,
 =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?= <70sp@protonmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, Aigeus <info@aigeus.net>,
 regressions@lists.linux.dev
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_iommu/vt-d=3A_Disable_superpages_?=
 =?US-ASCII?Q?on_Haswell_when_integrated_graphics_is_enabled?=
In-Reply-To: <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de> <sashiko-outbox-256317@kernel.org> <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de> <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
Message-ID: <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Am 09=2E12=2E2026 18:25 schrieb Laurence Oberman:
> Hi Tobias,
>=20
> Reviewed-by: Laurence Oberman <loberman@redhat=2Ecom>
>=20
> Nice simplification using INTEL_HSW_IDS=2E
Dear Laurence, dear all,

thanks=2E The Sashiko AI review is really cool=2E It suggested me to doubl=
e check whether this many PCI fixups were needed, because they were expensi=
ve=2E Knowing this simplification, I can see how some of the other quirks c=
ould have been implemented differently, although they may have been in plac=
e for a long time=2E

In any case V4 has passed the Sahiko AI review=2E Do we still need someone=
 else to test the patch and add their Tested-by tag?

Best regards,=20
Tobias Laas
> Regards,
> Laurence
