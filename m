Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275093;
	b=u1sQ+OyLMO+gxocRTHAV87kJqzMkkJKoXIYyYXr4DdiKQ6FPbdPM4ejaROjOAVYyc7+O
	 5rDiaEffex77Q6WcvK6bblVBckTlH7SJnetFgTmwX5VlvJnOH9VZf0hl8tNtlbphS3r81
	 bNP/ZEziocNmipTiiHX7iiz/Qr/ien+3vXflVH7k89/mnEf9enEzWmFcWJa63iDyy53fb
	 +zjWFA7/7IGlvnxdQy8/d+3O0soxkAU5q2w0NP+Rl/2lhdy/hYT7xzRu8wlb6jXhvBc84
	 ktMBKomAhUb+Swui9Uj8uCnStt2yEEdL1YmtVFf7XDufGiC8TSaxxW3l+gr3Yy0OPPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275093;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
	b=Ca0bRorpC4TElWxdfs4KmIyj/SwSeM80vQ/byhq88l44gmqC7oX5CWfLhPfiZh3b4ImJ
	 Ggv5dcZE/OsFP+y+Ug7wPZ6a/2Nrn/7NhDjHNPNCDaMINp0RtufSL5bYDsvo7WOLAHVej
	 YZIX2vmk5wlbUHg83Szr2s6z2tukOGVNJpreB1UTt2DibfD9z9SuNSVwKiUrT4/Gpqy5M
	 ZioPOLXKm9NqdFJu8IUzsGPfURu5reBUF8dz1oxfxlX5CUn6qcTtuBkVaZxCHc16ItSAJ
	 hdNVXD+n7fGuoQ6+BInQeY+LUp+i4Ac1aavJL84m4QuXSxld7RhgnkePgJ5M+QV04nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="VdsgY/9R";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fkkSYzgN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B532606A324
	for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 19:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B532606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VdsgY/9R;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fkkSYzgN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275091;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
	b=VdsgY/9Rs+zj++zIKd7RUL+ABpCwKZNfPfD9OEuwLOH7nrnwDrGWkIqLpT4JvhvbD9PLQz
	34Dc8WZp4tqagf5iOZgKh3dNnIGfybpl5XXzQOYD6Xmm63zt4gVGcnj2H1A/QkurfsydZM
	1rhYVrGbyagH6SSxCis93PSu0dBxxAM=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-329-Huzy7qqUPy2vjf5wGfPPHg-1; Mon, 14 Dec 2026 19:04:49 +0000
X-MC-Unique: Huzy7qqUPy2vjf5wGfPPHg-1
X-Mimecast-MFC-AGG-ID: Huzy7qqUPy2vjf5wGfPPHg_1797275087
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so231682eec.1
        for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 11:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797275087; x=1797879887; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
        b=fkkSYzgNj38XA7XeNLBtQlTfrsqjTsSHijuMfAKATjFDnYtnK0wBWheupbpw6qczfG
         OAS0IvXhr4fH10pPyUwzXfaagyU+XyElDQfsR+bT3KhHgCF5vAfI45sA+JgsqWwaO3Eo
         zM0a11NE7pc8pxEqFwhBqydlg+NdUq2uo4C0mLro39GnzNDvSugmJ4Pj2pJ/p9koLr41
         r1cjgJycZ+uO+SVLIA7jjZCTa8BRjhKSb8vPQ1PINvbvn0B4TiZa5DdeP3Mm/VoOQ0Jk
         T1/HGAW04Jz8sMXjIsgjlDnZsBPejwMUZNkE+dMslisDt/MBXkgixQzmVNShSlC0QCPZ
         2ciQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275087; x=1797879887;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
        b=0y7aqFcOeKAcg/NoGk7rGEOC8fFDqcKAXOh42cfAVJfa3xI9/o23btgYLrruVzzVzp
         AVInKJ4YwHibqiKVqvMwuuFktM4CGjX0NY4h03sRXxa8+6aUasX278GHUsojdi6zqwtK
         OOvl6qQl7gaFJZQAuc4Bm4XQQn0nAQdSQJ1qm5Mub1GrYZBFaP1cZNC6h7tduJgxf8Y4
         vIzA722FY6awHpx8SWMxZ7+Ogw1K6Wy1EuPgBQyXTiADO2uOLwy8GWlc369PE7sAuEJk
         XBCJ84Ph3zvWcvZJ+RvYRZHBWAz5ZBmlb3UUiZvtbuLNlUkEXF0Wm/Aq0oeRWxVOZ4ds
         GKew==
X-Forwarded-Encrypted: i=1; AL+hErGCMy6UuXXmbUxFko1G2AHmZPW+VJC7nFAOYs3cJ+JEF1lxLK9lOX0siOzCiqrhPiUcExeFDD60xeM=@vger.kernel.org
X-Gm-Message-State: APuU4Z88VQLNYi81HZf7QqlyTtKEvddc0q45dgqS+WtTxmRm4xg7WZcz
	6NJjgJQD88dvW2lZ88XGdIk9+pGid8EguNurg7gZiqZIWjurQIcUIZFOY4Y/SpQEJYCKJr8LMpp
	S0De/h4GYH4686RqbmizEv5ILBoTH18P7twqt2lUCJe6YJxrgBU14yf/mMveklw==
X-Gm-Gg: AZFdTZem2VRKVItFtekWcL55JHXaL0vNjo8VJaFDwpO1vKTIk7uca+IQCw/6WkaNCho
	S1b55w0tpmTfsXVkupVwrdZNQTFSP+1eZ5y5Zwtwa2ODOs2CCJwaOyRAShT/vbgFSs9qUFj+9tr
	mLEIDCCiWME2IUzhlglkV64kY3ePoxdEH++PuYBCD0FxqoOedZ8pEdjdtlIv2+ajV3WTfP2JlEd
	oMNwpcP1tMGgJRpEKm9gxvPKQ9WSreJseptwgFEC3pMHGFJO2ifGaB6UAfacXDzD62NiuRVyBq3
	1oWIi8dg76l2iG7dI8tvEW5dcEFh+VqG1TSoQbD+2zZCBXnU8mcqhqe+LYg2LHGSCHhL9zpAIWv
	9hAmKuE3VoB9RH0+KCmWXOaZZmyJDdTzftvcYCOD7uA8l+WMgvC+T3HmELeQO7wWn38FAFww9mX
	WnlWM9MzICFjvkEUryRSg5WZuqyRWZAuA/jRWMeQeGJi+VXP+kO1IxshBQUjILjvNjo0bWar0du
	6q8T51cFw==
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr7520049eec.12.1797275086501;
        Mon, 14 Dec 2026 11:04:46 -0800 (PST)
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr7520008eec.12.1797275085742;
        Mon, 14 Dec 2026 11:04:45 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm30280495eec.17.2026.12.14.11.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:04:45 -0800 (PST)
Message-ID: <691caaea93878178f90805465a34c10e5f0d9538.camel@redhat.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: =?UTF-8?Q?=C5=81ukasz?= Sobala <lsobala1@gmail.com>, Tobias Laas
	 <tobias.laas@posteo.de>, Baolu Lu <baolu.lu@linux.dev>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Bart
 Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>, Jason
 Gunthorpe <jgg@ziepe.ca>,  Joerg Roedel <joro@8bytes.org>, Damien Le Moal
 <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, David Woodhouse
 <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel
 <cassel@kernel.org>,  Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Date: Mon, 14 Dec 2026 14:04:41 -0500
In-Reply-To: <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
	 <20261211230317.809355-1-lsobala1@gmail.com>
	 <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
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

On Mon, 2026-12-14 at 19:20 +0100, =C5=81ukasz Sobala wrote:
> Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell
> when
> integrated graphics is enabled
>=20
> Hi Tobias, Baolu,
>=20
> (This refers to Baolu's suggestion:
> https://lore.kernel.org/all/c42933be-35b5-4621-9981-a32dcb544230@linux.in=
tel.com/
> )
>=20
> Since the early return is being reworked for v5, one more case could
> go into it. Some Haswell CPUs have integrated graphics but VT-d fused
> off (e.g. i7-4700MQ). There the quirk has no effect, but as far as I
> can
> tell it would still log "Disabling IOMMU superpages". The same goes
> for intel_iommu=3Doff.
>=20
> iommu_detected is set before PCI enumeration, and only if there is a
> DMAR table and remapping is enabled, so this might do:
>=20
> if (!iommu_detected || !intel_iommu_superpage)
> return;
>=20
> This is from reading the code (with help from an AI assistant,
> Claude); I haven't tested it on such a machine yet (but I can).
> It is only cosmetic, so feel free to skip it.
>=20
> Best,
> =C5=81ukasz
>=20
> On Sat, 12 Dec 2026 at 00:03, =C5=81ukasz Sobala <lsobala1@gmail.com>
> wrote:
> >=20
> > On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> > > Since booting with intel_iommu=3Don,sp_off avoids the problem,
> > > disable
> > > superpages early during boot with a PCI class fixup when a
> > > Haswell
> > > integrated graphics device is present
> >=20
> > Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2
> > 8086:0a16,
> > Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6
> > plus
> > this patch, booted without sp_off. This is the AHCI case I reported
> > in
> > https://lore.kernel.org/all/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJjB6ih=
buFLbxAJBQ@mail.gmail.com/
> >=20
> > The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
> > superpages"). There were no DMAR faults or ATA errors using the fio
> > reproducer (30 s, 12 GiB read at 411 MiB/s, err=3D0) or with a 4 GB
> > write in 4 MiB blocks (dd bs=3D4M conv=3Dfsync). Before, large writes
> > on
> > this machine caused fault reason 0x0c on 00:1f.2, ATA link resets
> > and
> > ext4 corruption.
> >=20
> > Tested-by: =C5=81ukasz Sobala <lsobala1@gmail.com>
> >=20
> > Best,
> > =C5=81ukasz

Hi =C5=81ukasz, Tobias,

+1 to the iommu_detected check. On distributions that ship with VT-d
off by default (CONFIG_INTEL_IOMMU_DEFAULT_ON=3Dn, e.g. RHEL), the
message would otherwise be logged on every Haswell system with the
iGPU enabled even though the IOMMU is not in use, which could be
misleading when triaging unrelated issues. From detect_intel_iommu(),
iommu_detected is only set when dmar_required() is true, so the check
covers the default-off, intel_iommu=3Doff and fused-off cases.

Regards,
Laurence

