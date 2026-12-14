Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272473;
	b=XsTL12ujOM368z0Uk7/1IQzcTK/kLqY8E2PTqyzU7DNdTTRKPpMP+T1/DNb4h5YPzBaZ
	 cZxSGV2zZEgOxsHl/vNOSffh4QcF7LxzB3FXf1K2ZfXtVWoRxTCAoCdzw0Ydm03bk0/FU
	 Ls5s+pTLhf8wRsLALbq2GsMWj/TOgzccecNFfzsHq5o7sZ5YFeF98hZryAr3xZ7Pob304
	 f2Fr+0tWigCKJhFD7H0mBwiwOndKQQNqs8U7r7vdRGy7j8eIWmLMwpJT9T7CWvww/ypvo
	 TFnWPrkGG8KPvzu/vC5TteMLMyuBPWIzAbDiaT98C14A6iBlZ1OMSr4fd6QsIvP7zAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
	b=NH2KlXlgUYlfH8LeO3wm88Wj+YXy1A0eySS4dKt/cBodcI4cf8JPr+qhJaUtJ0qhqOGg
	 ox5g+EnCxpuZrdlcrPQFDDgaP6swDB1KusUQpVbIxDhoTulH5o72StbZoktDng9wqcOcW
	 7ecwNiNprNQfKG5AtVmCG6BV4Gckxz15gzywjN28Eagx9QovQLDxGlpBmQvG9IHNoaypf
	 RqaazatNHWjdbdqJT8sA61fAVHaNH2VqGj+QpheX04Sj+obRuZDEthOJ4zE3p/jldJkSo
	 CQqTPzJX7ffozodlsZo/ml47nDx2ZpLNbpkcAevqHNDuFy134lR09hfhrqcxwdYha/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUGKAv+7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF597606A683
	for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 18:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF597606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUGKAv+7
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4fb5d96b3so4529377b3.1
        for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 10:21:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272472; cv=none;
        d=google.com; s=arc-20260327;
        b=IvCKZPM60fHbPDzk40HNgw+tTqfRa6qquqZcC5gJ3zQFdzP917KE/JOK/WkLLdzJCu
         /UzNtqTRmDSNdtK3FDPwqT9GpTvyUwAGtbSinaK4VGErBq9Pp5PbnEQxtJzljQTd9V4k
         N45xncfNPvqvIoUOYUoBNw8nnxmrH4b/VnDGMByU4qM3Uw7vtxPAYHaCjITbK7SmuTTc
         FaNFXmzdPZgrDj7QJOf50FQs0X1rfuV74CjqLKpoLRDL8/F0luHfN+6T5QHSHxv9tJeb
         UMDz7yA9npLY563EAEtxkJ6vhVFGGTK0nHq488vvu/hgRLbfeL+40Hg9rb/9njn6R0bu
         LEFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        fh=Va87yFgTOstRLwZ7ABfiKwbarukpHFNBaMalp15Ry0Q=;
        b=jrKT3WWA9ptoS1lKCG5RLu09xEWFHxBwrgQZLRJl7RlWZY6zEIx/ZB13mODMR6/BjI
         MWo252fVs3OvUCydxPpPfiAoTZjj/V5d8AYy7Lyd/98SiStV4mhSGNyh5CS1dZxfYeqz
         fyptVRibpPSFtUgTx347Iamr6TUx2BX34t29Jt63Ek7nHS1LEQ3JeCrqClUkOZLyjixq
         MFLGKD/7y/4IPxX0wPLAzC1BQQ4SK3zueXphdFXavU3pAszizKZfOq97/8D8C03A9C5O
         cck/GUy7spN4wxoYh9Rk2GYyETm9N6sSTUjawQYWq3vo7kEhUbB4n1u56sDzBcAHSkiO
         s+hA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272472; x=1797877272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=hUGKAv+71QpG2Ix78vhW1f4W/yX8EBzYGzfepO/wINwE0o4zk5f8EnU/ONU+ypGORK
         A4flDYDWneXDkNUfGy5G/yQzO6qqcKlS16zXC6Vax9A2PD/RgFBvqFBJrL0ukUbVSBMZ
         fQkmV+DCgdadKdT6rYwVeD+gTmRaJUdsTzkzEb3NPs2qu+UusJ/dRX76lGVtbDJoogtG
         y6Du4K0NZ8wU5b29J3D++YAUx0JYzSvB90L+6JtMn+DbC/GNltjpUW+uy+9sjljRY9N+
         CtUgXiSvbXxYYUQeZn4skvAjRTtETAxsVqOxhC8ty08zxllkXwo9CrzucXuzKWJ0iTbv
         fxww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272472; x=1797877272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=K94lJmFmYqEz2OqJmWMyLx7c9r1dP9aHaqIrRj5qxVjYVr2lgNxmqr7zjBeQGV/WN0
         U8dEevvIUlnDzBOgvgR2ChxE4tVAQJ2Zh0AqXnWcwhTCQUre1wl723yZVwaERtTzpLm2
         txg4th5fjURDbiq++BgBoSgIaVvoB80klKBH/qCBkAvD5+kamOSPUVnZOYo0J2hg3Pr7
         L49k6epVFVgbc0DBqAJ28pK/KUHB5gVAzwsYnw4gBnX1c/Z+lPbwdU7Ud6M17a7uCKMj
         eN+wh67QVUeFSLTSLMnvP0+TaCoXQHO1Htp3h10XWVOav2NReammGFuwisySzzm7u++S
         DSyw==
X-Forwarded-Encrypted: i=1; AL+hErFomaOeCBUF1yrL7+EsqEo1QRwNihdI+5aMrD69QQO67znxnHL4Wxq4xmfG6RNBRWBCIVN8WisCwXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjZFPRYeT0dGLh65ADJNk3p2hY0nMb5JzoBYCpsSxYYnA6RFEr
	lo9Ec4P9FICIe7SvyS3p4Kzqb3JbF2Tb2TjA9ayw8xlKFjK9g6lic8ECP1M8SYmYCwkJsMrTpZJ
	5B67QXyF/XuTqh96w3Q+T6IQWk4QBhOc=
X-Gm-Gg: AZFdTZc7yaGHRKK372luFBT87JLQ3FRcejG7vBz9vdEN9SWq/RwPA8EJZPBu7Wmd8PU
	ihd2RhRL+odi2nLzz1j4wqncFARMQHpQhux9EMZ8jUyOOGDcCvL+NhKN7rbkndGfda6VvbitNGE
	h898I+yyz0fZfKDXL3ZReugLHmA65c1uZZBEp2VwWhT3wzDKJ+IPFxEOWD1mYSj2h3oSyca85Rj
	7esnc9u8SfLUL24XJmffm6sUL9FzTxDIETgnkHTR3kwDEou0GRacrV2jGiR2cgqzjszYYSCqGlI
	wJFbDoL5sqWcgUP3RrRYEHndFDPeKb2fGS+To43Ch7gTIwMD+lA4p5u5bYNN12Va6RkOv9lN7e7
	W1xXhIaAtMI0hmAMTG3VpP3QUYC4VcBLuMIRD
X-Received: by 2002:a05:690c:4d04:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b7a0c9ed72mr3590887b3.29.1797272471886; Mon, 14 Dec 2026
 10:21:11 -0800 (PST)
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de> <20261211230317.809355-1-lsobala1@gmail.com>
In-Reply-To: <20261211230317.809355-1-lsobala1@gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Mon, 14 Dec 2026 19:20:44 +0100
X-Gm-Features: Aa3M54oUf-VU0oOq8C3CwTkHKrXtVolXjdh_K4L8Sd43sAmW8V_6dpeBwJbEiPk
Message-ID: <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
To: Tobias Laas <tobias.laas@posteo.de>, Baolu Lu <baolu.lu@linux.dev>
Cc: Laurence Oberman <loberman@redhat.com>, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev, 
	Johnathan Chan <johnathanc@novasilicon.dev>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?= <70sp@protonmail.com>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Bart Van Assche <bvanassche@acm.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, 
	Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
	Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
integrated graphics is enabled

Hi Tobias, Baolu,

(This refers to Baolu's suggestion:
https://lore.kernel.org/all/c42933be-35b5-4621-9981-a32dcb544230@linux.inte=
l.com/
)

Since the early return is being reworked for v5, one more case could
go into it. Some Haswell CPUs have integrated graphics but VT-d fused
off (e.g. i7-4700MQ). There the quirk has no effect, but as far as I can
tell it would still log "Disabling IOMMU superpages". The same goes
for intel_iommu=3Doff.

iommu_detected is set before PCI enumeration, and only if there is a
DMAR table and remapping is enabled, so this might do:

if (!iommu_detected || !intel_iommu_superpage)
return;

This is from reading the code (with help from an AI assistant,
Claude); I haven't tested it on such a machine yet (but I can).
It is only cosmetic, so feel free to skip it.

Best,
=C5=81ukasz

On Sat, 12 Dec 2026 at 00:03, =C5=81ukasz Sobala <lsobala1@gmail.com> wrote=
:
>
> On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> > Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
> > superpages early during boot with a PCI class fixup when a Haswell
> > integrated graphics device is present
>
> Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
> Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
> this patch, booted without sp_off. This is the AHCI case I reported in
> https://lore.kernel.org/all/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbu=
FLbxAJBQ@mail.gmail.com/
>
> The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
> superpages"). There were no DMAR faults or ATA errors using the fio
> reproducer (30 s, 12 GiB read at 411 MiB/s, err=3D0) or with a 4 GB
> write in 4 MiB blocks (dd bs=3D4M conv=3Dfsync). Before, large writes on
> this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
> ext4 corruption.
>
> Tested-by: =C5=81ukasz Sobala <lsobala1@gmail.com>
>
> Best,
> =C5=81ukasz
