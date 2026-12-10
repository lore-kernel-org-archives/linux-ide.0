Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912665;
	b=OXYW7oQybRd9r6bGwWVVMDgfAWDZYXW4pSxEMNC/Z2xavkRjhnG6gPKyO/TNOttchcE+
	 i5jXroQFq1PfAFtBp5RsjdITnj/HTqmVcmcuqqomrL8Z8BZ8CCk9QQTWiwLhn5CYoOcep
	 ON8a7TBAT3UII51/YMTYJH3phUQW2M19UxqUA19VYiQ/PROmKMn3qx1foypXNTInqeB2H
	 F6KyzIzwOzbjjNsd04WUL8UgJrDdelOUFg1B90+8hojnm3w8TxnbawEqL2RIvMUPy0b4f
	 wqsPMDDLxZjyMmwIb0NKWBcdjYXv9nLF5RpI7be4tS2BmcbxLls1eM7wdNsTjiGt00Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912665;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
	b=5CGNs7R8hHgFDnfQARUj1aZvE3PYCoHzKEs4tEsZuMYPa/6judvS2yV6VnbOqZsabQYe
	 J3pAWh+maZosn9yudjlSBYQ4yeG8rhHvGcpiD068DDkyhJ39svt2aqLO+PFii6om/lwY1
	 kblPINs3+29RAbAgKmx6eAOra/hF3iP1V/1t+D+g3z0/a/Xe1iKR8Yarq5NSfrNuZ7k7j
	 HsRy5w+YsFY/0fCu6C+fgU5/5JmBy37CTqwUuoGSOitY/5yyUymcq72x9A1pgFNm3HETX
	 G+L9nvsHSs9Rf3baRNdDlLlE8woj5AwAobqjQBD07oiSvy4CyLtae1QjX/HNEfL0vZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cGCYvGrr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bEXlDNnT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8391606A31A
	for <linux-ide@vger.kernel.org>; Thu, 10 Dec 2026 14:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8391606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cGCYvGrr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bEXlDNnT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796912663;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
	b=cGCYvGrrm4oFTDGcqODRgb0SGZlQiRSCRwvQ3ZvMvrdh6AIeyZx8jXx/Aw+EPvFbAEXHDX
	Uf2qk/jD71fF1q3rXVceeSb23L3OObmgzqhY97V1YSLHrCPhbXF0nsCybkDjyde0I3xM35
	kg1rNarO3jvQ1SyMWe4cmkBKs/3I5k0=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-626-Adj02TsUPWSmMRWILo4csQ-1; Thu, 10 Dec 2026 14:24:19 +0000
X-MC-Unique: Adj02TsUPWSmMRWILo4csQ-1
X-Mimecast-MFC-AGG-ID: Adj02TsUPWSmMRWILo4csQ_1796912659
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921db6a9009so40395936d6.3
        for <linux-ide@vger.kernel.org>; Thu, 10 Dec 2026 06:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796912659; x=1797517459; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
        b=bEXlDNnTwVvb6LAia5SKeTfnkKo+PgissrlbiNMm77mU7x21se0POPyQiERYbI0Ggd
         0B2X3dlq1J4K5nYUIUim/5yA5kgTfzYiAmAP2vzwpvXEU8NN+zdHtqJUqAFLy/LtL/Iz
         6TBQ23oErG40AxO56zda1oZOlsDOaSIYeGpIw36l8frrFm/gSDkhxCX7Gbsk4jl3N6YI
         fShDlQ2KjAwLLpwQJE8Xfzw10FGHmMjtd3ynAug1kQ2s3qfh9IB+CasizjHWjjo/l9AM
         99/vUKVvMW+eCpS0vPV0s3AHjGnIeRpBFWMGiG19xu0H2tvKnxK2ZMnM0TiOI3l/i/pz
         UvEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912659; x=1797517459;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
        b=19VnMcNhyZLT0u7XYs3Ysav3LUq8qvfZowN9+BRvUCZvS34JGvhJzca/guZJup5Jze
         H2CJpNQQ8mjgHqyDIft8CSRhmhMMWf2Idpt/2/VOVKJKV7k3m/3OE/LDTULlgepw4+fG
         dPsl9kitDLe09grzuJjVJyP3qAXuFtzkXxZTXdUHyhGPE1CHDyqtt8HlK4oO6xW3rsFt
         ViNSIw3uMOgJ6CiEx7t8drf47Iqu/XR34tKfdiWC0pcuhTduaFD73t8XCosypJRKFGfh
         Iji+pk7Injs6cIWiGXjQTCLFK87G/V2c/va673gvRkrANIDCKbukXKjd/4K0QYUlvpAg
         wmBw==
X-Forwarded-Encrypted: i=1; AL+hErHZ+TpnrczNTXLqMKqUnD411a8Fq0nTIxiucRoWo1tZEj5ub8W9Wly5PCusDczuiazZS9Pn2F6IERc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OFYA7dHWnzcIdQt7JGxLeyzYQfkn5b4b2kVWl0VV0Znp7Ox2V
	TO0j1FrapV38pBYId9zD7IfUZQmrn3uULxVnYiVxfLhBTuqGTn3/xbY+uJN5TNkUKpkRRoVsi+o
	G82emvDDelUQvg6XKdT1wpyvNTlUdGE/ka/l0zcqLxK26sUtXDvBKMsokSqkKNQ==
X-Gm-Gg: AZFdTZelxEl8oatGQJh8L2zxQaRx7O8TTHl/6Xw2my/GTkpOeBpACCu8fHL64oyWVqT
	C10kzuRfdapCLyCyY17YA8/HRo/ou0S2RhkbzVi/SESYU1x+wKNFMSarkbecy1+pkPtWeJbNrz+
	zNHsEAAqTnddLfMW9vSSQbLGubPKwxRETzy6JoWL7UDvpnGeN1LTv8ADZOCtiHlUX/1mifv5Vcf
	Mt7Ie89m6kz9iK/keVpjtGqer6J0zUMREHn/nnznXk83VAEHUgoGG2KvlgvdzjN501cWKjoD4h3
	sMtX6/M5sQ2gHiByNUpT5xeZRNyQPsittSxW4DAd8+ATKsT2L64ozgbq756KbNYYZ/TwgJOAi+a
	XJH5EROqjXtqu7Z0gfUNhqXs/5K04/d/fiS3mN9Gg2oNzs16MLaBLkaE49p57TiWI/1DWFlct+r
	v3mPIp8BkWm/VdxufAqjGo/jNIEYb25GbuySbedqtpmDYoJL4F7+hsnd8Cax8yK3i409CeKPQ=
X-Received: by 2002:a05:622a:4d93:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55e7da2e746mr98043941cf.28.1796912659110;
        Thu, 10 Dec 2026 06:24:19 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55e7da2e746mr98042971cf.28.1796912658453;
        Thu, 10 Dec 2026 06:24:18 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4b5725sm48274421cf.27.2026.12.10.06.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:24:17 -0800 (PST)
Message-ID: <3d51f157ee18023bc3ac79a0496bae027fcac35f.camel@redhat.com>
Subject: Re: [PATCH v2] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu	 <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu	
 <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel	
 <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe	
 <axboe@kernel.dk>, David Woodhouse <dwmw2@infradead.org>, Will Deacon	
 <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, Aigeus
 <info@aigeus.net>, 	regressions@lists.linux.dev
Date: Thu, 10 Dec 2026 09:24:16 -0500
In-Reply-To: <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	 <sashiko-outbox-256317@kernel.org>
	 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
	 <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
	 <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 12:23 +0000, Tobias Laas wrote:
> Am 09.12.2026 18:25 schrieb Laurence Oberman:
> > Hi Tobias,
> >=20
> > Reviewed-by: Laurence Oberman <loberman@redhat.com>
> >=20
> > Nice simplification using INTEL_HSW_IDS.
> Dear Laurence, dear all,
>=20
> thanks. The Sashiko AI review is really cool. It suggested me to
> double check whether this many PCI fixups were needed, because they
> were expensive. Knowing this simplification, I can see how some of
> the other quirks could have been implemented differently, although
> they may have been in place for a long time.
>=20
> In any case V4 has passed the Sahiko AI review. Do we still need
> someone else to test the patch and add their Tested-by tag?
>=20
> Best regards,=20
> Tobias Laas
> > Regards,
> > Laurence

Hi Tobias,

My Reviewed-by still stands for v4; the v3 change to only call
risky_device() on a match looks good.

An additional Tested-by is not strictly required, since your testing
on the affected Haswell system is documented in the commit message.
It would still be valuable if Johnathan, =C5=A0imon or Aigeus could confirm
v4 on their systems, particularly the GPU passthrough case, as that is
a different path from AHCI. Beyond that it is up to Lu and Joerg to
pick it up as a fix for stable.

Regards,
Laurence
