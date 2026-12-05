Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486581;
	b=oQMg8pjB6YP24Cj5o+20Uf7Ym/09KLg/bKpGd/+9OYg4tei6k6mJouGzTlFyDTvQyKbO
	 MIP3u2JouhmwwnUMiKp3p6egzR0ashEcKQuUjUaV/DbfbKpGfWv2+WP1McdGcamumnHJs
	 /DjRuaMs+najuvY7nmLgix/yY1Z0CUTKjfrqnAxpJvqVhcrKvr5F9tiMOT718IXHUTzW9
	 Rd+LItEVjbCj3Rh7Mm+l5CAd3tBFmN688AI4ZBjv/JcbnZmXnEBfPU+gZ3YK6W8p6Vsli
	 p5+0q1Hvai1YuE0OqKs4pAsCT1jSmsBRmSRiO2W3CpQOK26ZEYnlK84p/a1SWW5iWYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486581;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6+1ol3xS4jhmlbJ1D2FyO4An/OGSahNKr5kl3v64chU=;
	b=3hDFyaQkous657bV6d5V2k14f8fyS+9ucrZQnwc4H0qww26EuCvgGDEL9naYJfjXBfsf
	 L/jfWv0EcIStzL93Mwy7KVeRqA0uwX5tiM5TewU3sfrvp+szHnPPPdqDAlyL6LI0kwscC
	 zwEKdch4EbRmCJrImMKoZrxUyYP4PMCglJDvTC1rLemwoU9ofz1vlyyaMPC9GM6KXKLmp
	 LHQ8HGwACDZ9sNAPsSSwwJEizHrLCpk6GcL07A++hnKyzHfWAvrGahTReHSfeGOt3oF2F
	 36d6Cmml2tbJEnOx/OYVganL1gNn/rppuesKiHUzrEIgUPgHn+1th8cHLR9zNi7vU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=iatYVIbt;
	arc=none smtp.remote-ip=79.135.106.104
Received: from mail-106104.protonmail.ch (mail-106104.protonmail.ch [79.135.106.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C65606A32F
	for <linux-ide@vger.kernel.org>; Sat,  5 Dec 2026 16:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C65606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=iatYVIbt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796486577; x=1796745777;
	bh=6+1ol3xS4jhmlbJ1D2FyO4An/OGSahNKr5kl3v64chU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=iatYVIbtqXw/ILdOoYFn9MiKP7BIAs5iZROdekpwwP/ydNYvMgtDnoMXSlA7tjGFw
	 bKSw2W7rb7HE4rbOyU2PXyRS3ujJCjZMWCwrg/W0nkCtsXjqtcWlK+lxf6hjOjsEhD
	 La5u8Dz3YIXsl+4OkgMZmLuCdgBfRkgWwAXI+6PZo6H8YkTGa2C/Qy0RaWTO9HxSSz
	 5GBKPNUn/DTMxQUzRlyEn/UEmK3VqK1db4sqpnRjbcG3ihJuXaQHNeVJUoIk+1cgMx
	 6+7IZ2K3hOiSEwoyssHzKsbQ1ypzQg2Pm/98Hvjm6HaTuiYF9Z37uSupHbeEo2OKgn
	 EL/3v2jGxSRpg==
Date: Sat, 05 Dec 2026 16:02:51 +0000
To: Laurence Oberman <loberman@redhat.com>
From: 70sp <70sp@protonmail.com>
Cc: Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Thorsten Leemhuis <regressions@leemhuis.info>, Tobias Laas <tobias.laas@posteo.de>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev, linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
Message-ID: <W7tPZgBkVdajIuNGLZlpdxHu07nV9RkrT3dJ5e_xacl2WZ3bcBXQvfTaVNCZwfB8yWcct_aJBmYcogu8_dpgxVvoRFKEZ9Fm7moanuCd4TE=@protonmail.com>
In-Reply-To: <0Fo0X0ZiGX46GnFyYjv0tHPnkSnYbA-mgSd7NaLk-FRqf2Qm5hjzXXU03DmrkV7D8bs5wwx94kiBQhsCug6jyU55_E67FmolcnGcfVe_mm0=@protonmail.com>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de> <2adaf0ef9e1a2fa18590f7d8dbf203c0f7de2be7.camel@redhat.com> <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com> <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org> <f323c3d62265dfe90fa71514028af4d35f6e2420.camel@redhat.com> <e_efhbm0Vxq0FxO3-QqPkyhGrjzTvBDYmUOsGgmebVSyd0qsXXxYFXwC9sSjRAP06gcpsttHunBLtc0Mmt0cIjEI_0sDXL61lnxHhmuaxWs=@protonmail.com> <l7ImnFzOgVkMzGhZoxCBcI1dAbMnO2NlsstuK-4sh3CyOpWhWAC1RqFIr4CW82iTy3FZe2r1k4EFFtecv5PClmy_mvh10vI9W_W5Z5p-jlo=@protonmail.com> <0318408a-20b8-4237-85b2-e522883f5436@acm.org> <988593f8f1fd0936d145895ed06b2de34f63225c.camel@redhat.com> <0Fo0X0ZiGX46GnFyYjv0tHPnkSnYbA-mgSd7NaLk-FRqf2Qm5hjzXXU03DmrkV7D8bs5wwx94kiBQhsCug6jyU55_E67FmolcnGcfVe_mm0=@protonmail.com>
Feedback-ID: 144929603:user:proton
X-Pm-Message-ID: 0f945ff1d24e53b01bf183bc7ffe2742220d0fc6
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Saturday, December 5th, 2026 at 1:12 PM, 70sp <70sp@protonmail.com> wrot=
e:

> Hello,
>=20
> Just a quick update from me. Broadwell might also be affected. It has som=
e sort of workaround for iGPUs and I'll try to dig up more information abou=
t it.
>=20
> I found the completely same paragraph in both documentations:
> Intel VT-d superpage: support of Intel VT-d superpage (2 MB, 1 GB) for th=
e default Intel VT-d engine (that covers all devices except IGD)
> IGD Intel VT-d engine does not support superpage and BIOS should disable =
superpage in default Intel VT-d engine when iGFX is enabled.
>=20
> Haswell:
> Page 43
> https://cdrdv2-public.intel.com/328897/4th-gen-core-family-desktop-vol-1-=
datasheet.pdf
>=20
> Broadwell:
> Page 43
> https://m.media-amazon.com/images/I/B1coNJwn%2BlS.pdf

I've found that this exactly same paragraph is actually present at least fr=
om Ivy Bridge to Rocket Lake. We know that the issue is definitely not pres=
ent on some of these CPUs. I am a little confused. Will continue looking in=
to this.
