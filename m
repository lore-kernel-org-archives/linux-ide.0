Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254922;
	b=vosj6GhNnQgPgkJKIFEz66F/BZ8bD1IprcbutvPCgAq/covdf33mtkXE+Gl3XyY+Hv3C
	 y2AFI46i/Aa6uSbWvzzhSOP4lYiz36jmwWKRSCQovnzgisu2vwHUl/ObutKkROInXpvrY
	 ZiC55+UBS/dLkXR9vKeqKRiKo+awo4rYyCD81Is8HPaOrSJctiMnKhAM8tbF5+fU3//2J
	 UU6hQivMDydEJHK1akRbdxdtNdvVGhjJtetACBoflSQkeBAjxBAFHELM0APCBMSOzky/C
	 kqRZdqHLppF1DP4CMiCludQGBOGSPj6bRGp7geZY2at3vHACtGZTCzYWN2NPE0UYqmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254922;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=4vBr4dxhUW3U07daX6JJBMYrwPB9wKs10/4I0xf2sOA=;
	b=PaOk5GCiXTJ5LJyatADUkmoXOwBKKItSfOYzQ66PAfB3quoKzFoSLxULpSuwsyK72U5y
	 AQZbBu4Hn+4YsE8xL0B4wEQregXANhzZfodvKfPfOp3cJibZlHRcGceU8EWiaWuj3v0Yw
	 uD+7sUnPBjR6R0bIbUuOu+XmkaNph1OFvoPPQ9HL1KuTDVRCP3Ff+R7i7m7y+2+eT3eEe
	 uVYBi7KUI1uZwobmFo7TaHe5MMB1IhzPuaSU+kEFI2ocVNvp1j78yFH/ATHHymWHPhFZg
	 Zm5F9WVV85cIRwtw9LPxwtSZs5IpSb345gnovtsI+k/ff+WyGnBGrosBp6Czkm7i+ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=baKbtEID;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aweEvYV3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D41606A31D
	for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 13:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=baKbtEID;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aweEvYV3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797254920;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4vBr4dxhUW3U07daX6JJBMYrwPB9wKs10/4I0xf2sOA=;
	b=baKbtEIDpTkS0qqDlh0w5x4VGOfaGxRVgm4IkqNnstZZEMQeCZkCSBvF1XbJ/jO1FSzhah
	Pxr8asRG1ZEScdb0EeSHwdcEDhU6nzO9DyBfHvZjIdZUCXjquL6j5tf0teAciJpd1bvBX8
	4sewQ1VIe211LnF3TkN2AQNcqi3g3t0=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-183-agiRprImNNKosMG8Gq276g-1; Mon, 14 Dec 2026 13:28:38 +0000
X-MC-Unique: agiRprImNNKosMG8Gq276g-1
X-Mimecast-MFC-AGG-ID: agiRprImNNKosMG8Gq276g_1797254917
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e119cacab1so1997917b3a.0
        for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 05:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797254917; x=1797859717; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4vBr4dxhUW3U07daX6JJBMYrwPB9wKs10/4I0xf2sOA=;
        b=aweEvYV3LzPfP4AsrMR2gJD/dhdbYMXaWt4SfThT7CT14szcCL1V6cG8/NmG0ZRsbO
         GBzM/6tPTpiuUOaifR6nvZryoRmCzMQv1HmzKBesP6iMHD8nOVbIxfzIJGGsAaAFCMdD
         yKaXHs+bKAhMjCLqSJeqTI6evu7oTlB6opVOkFmlP/eM0zGeiou/D7HGBhrz19WKoA8k
         TIdGYob1TPuzLJt/T1ddMd325u5sByQMMd8nKBpMtsP3NxphyuHmxmylhWVzbJmFa+WM
         fDWoxQ9KzqSWAvJX7xeALOHS84qJbGVjyMqjSrBQtfxzoXNftyw7IZzqKOA4QIWYCdS2
         oxLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254917; x=1797859717;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vBr4dxhUW3U07daX6JJBMYrwPB9wKs10/4I0xf2sOA=;
        b=NWwL60j641kkLRmu4jrsJOoZ7aK6DIg/LKN2OKIluaBirXYufpwIiVnrRqY2wff1w4
         mjsRkJ+SUEWo9GM/LfqbbGJC97DqaG5ElDAd04R3WqZXGQ8M7G/+1mwn8opzXizbD36S
         XmPVNkYD3vaLeA69E7gTJB4ifzZESPkOSz3Dbb87UQV3EHuhLKXq201ski+5ZLuyYWvy
         JkshFugEbpZvg7TNaxLH8VBrWle5NoRTyTuYI1nPnt6wEYIml16DgPakCLUKtHneZSMY
         EV2RACKlU0Pe8db6IrF8lhVafH+3jIv7L1BBH6OkZwtWokgLAsFhPpNLrCNPKr1Cpr/e
         /MoQ==
X-Forwarded-Encrypted: i=1; AL+hErHmDMkQ5kVC9ECGKPzaiBkoQ3kohbYhwVfYSfQ9cdzU5mSfp+HpNgOHxb0LNGjXhir5HXT1dqU9vxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTK5plmyQz2SQ1zNSKGfgH9IHc5QqvCtnGCsfst02rR0y4TCbl
	uRgP8L7ssWCr33A5vOl6K0EQnyt2wEJkyb9fwFmPFOMJvQIUM7YIIvPaBq2MWlNlZfmaX83iEHf
	a/TIM7w65Ms5xi+wwOkCW8aDMXeIVhEEUITz0OZlYfNOgQ7DWu3HX50iKDZKbvQ==
X-Gm-Gg: AZFdTZdHsPO1AF8UkpilLLTmiyVyhGG3Ve25frtsJjMCGqJswa/gBqv/v+MJzXMc2P5
	Bhorg8fOWQbhyTEoQLUrItFEm4rLbwLkmvwhHjXZMtSlVUKTg6gRdIBBm+iyrheTNYPR2TtVnQm
	8cd7cxWxuetydxh7G6dCSkM52336jkru/ICz1JPS8rESzn0TL7QdbAwuGucQ1dpyjQu1mqzWvOR
	yPd3f7q4vLLCsiAVTCdIZ47f58aK/V1q6jVjyWeKWT32VREx5A+YOiau0Rbmw9FLME4Vvg2p1z/
	x4GK5jw/Vk0SG4Sdw9YFHrX6FXawb3YWLo0o7wJRgqxirnoARF9lxKPuvmV4xg7ySbiaT8e9DqQ
	nMgOFI1Fo+FpSpt4ZSs3nooAENxobFvgR8cSTUTtKyCKYXbeqe2Gvkpw75e4OW04TCdkgAzZopM
	I5nf4UWr/dYLswEE+s0tBNZobrCZnC7LYVdTCYfqCnwMpqjK+FF/zPb8J2pdKRUAuqqOFouCz8V
	Sg4io0+7A==
X-Received: by 2002:a05:6a00:1784:b0:8d6:d253:1e95 with SMTP id d2e1a72fcca58-8e9eb2a2baamr4806524b3a.58.1797254917162;
        Mon, 14 Dec 2026 05:28:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1784:b0:8d6:d253:1e95 with SMTP id d2e1a72fcca58-8e9eb2a2baamr4806494b3a.58.1797254916656;
        Mon, 14 Dec 2026 05:28:36 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad725sm3687456b3a.20.2026.12.14.05.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:28:35 -0800 (PST)
Message-ID: <0d199acd85da66a8f2361eeb724978fa826bc9f8.camel@redhat.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: Tobias Laas <tobias.laas@posteo.de>, David Laight
	 <david.laight.linux@gmail.com>
Cc: Baolu Lu <baolu.lu@linux.intel.com>, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, 	sashiko-reviews@lists.linux.dev, Johnathan
 Chan <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu	 <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Jason
 Gunthorpe	 <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Damien Le Moal	
 <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, David Woodhouse	
 <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel	
 <cassel@kernel.org>, Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Date: Mon, 14 Dec 2026 08:28:30 -0500
In-Reply-To: <0F1E398F-1347-4554-B354-768F696F8FA3@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	 <sashiko-outbox-256317@kernel.org>
	 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
	 <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
	 <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
	 <c42933be-35b5-4621-9981-a32dcb544230@linux.intel.com>
	 <20261213103130.4117b1ae@pumpkin>
	 <0F1E398F-1347-4554-B354-768F696F8FA3@posteo.de>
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

On Sun, 2026-12-13 at 22:18 +0000, Tobias Laas wrote:
> Am 13.12.2026 11:31 schrieb David Laight:
> > On Sun, 13 Dec 2026 16:20:47 +0800
> > Baolu Lu <baolu.lu@linux.intel.com> wrote:
> >=20
> > > On 12/10/2026 4:00 PM, Tobias Laas wrote:
> > > > Intel Haswell client processors have two DMAR units, one for
> > > > the
> > > > integrated graphics (dmar0) and one for all other devices
> > > > (dmar1). While
> > > > the latter supports superpages, they must be disabled when the
> > > > integrated
> > > > graphics is enabled to avoid DMAR faults. According to section
> > > > 3.1 of
> > > > volume 1 of the Intel Haswell client datasheets (328897-010,
> > > > 328901-006
> > > > and 329001-007), the BIOS is required to disable superpages in
> > > > this case,
> > > > but unfortunately some implementations fail to do so.
> > > >=20
> > > > This can result in DMAR faults such as:
> > > > DMAR: DRHD: handling fault status reg 3
> > > > DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault
> > > > addr
> > > > 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
> > > >=20
> > > > Before v6.13-rc1, the superpage level used was the smallest
> > > > common
> > > > denominator across all DMAR units. Since the Haswell graphics
> > > > DMAR unit
> > > > reports SLLPS =3D 0, superpages were not used when the integrated
> > > > graphics
> > > > was enabled. In this case, the BIOS exposes two DMAR units; it
> > > > only
> > > > exposes one DMAR unit when integrated graphics is disabled.
> > > >=20
> > > > Commit c376a3456d8b ("iommu/vt-d: Remove
> > > > domain_update_iommu_cap()")
> > > > changed this by determining the supported superpage level
> > > > independently
> > > > for each DMAR unit. So the non-graphics DMAR unit can now use
> > > > superpage
> > > > mappings even though the graphics DMAR unit does not support
> > > > them,
> > > > resulting in the faults described above.
> > > >=20
> > > > Various non-graphics devices can trigger these when
> > > > intel_iommu=3Don,
> > > > including an NVIDIA GeForce GTX 970 passed through to a
> > > > QEMU/KVM guest,
> > > > an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device
> > > > 1f.2).
> > > >=20
> > > > The issue is more easily triggered with commit 9b8b84879d4a
> > > > ("block:
> > > > Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased
> > > > the default
> > > > max_sectors limit from 2560 to 8192. Since a superpage mapping
> > > > can be used
> > > > for I/O requests when max_sectors =E2=89=A5 4089, this change uncov=
ers
> > > > the problem
> > > > on my system: the kernel fails to mount the rootfs (XFS) on a
> > > > SATA SSD
> > > > connected to the Intel AHCI controller due to DMAR faults.
> > > >=20
> > > > The issue can also be reproduced with the following commands:
> > > > echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed
> > > > before
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # =
v6.17-rc1
> > > > echo 64 > /proc/sys/vm/nr_hugepages
> > > > fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
> > > > =C2=A0=C2=A0=C2=A0=C2=A0 --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge -=
-iodepth=3D8 --
> > > > ioengine=3Dlibaio \
> > > > =C2=A0=C2=A0=C2=A0=C2=A0 --runtime=3D30 --time_based
> > > >=20
> > > > Since booting with intel_iommu=3Don,sp_off avoids the problem,
> > > > disable
> > > > superpages early during boot with a PCI class fixup when a
> > > > Haswell
> > > > integrated graphics device is present (using INTEL_HSW_IDS from
> > > > include/drm/intel/pciids.h ).
> > > >=20
> > > > The issue appears to be limited to Haswell client processors:
> > > > earlier
> > > > Intel Core generations do not support superpages in their
> > > > IOMMUs, while
> > > > both DMAR units support superpages starting with Broadwell.
> > > >=20
> > > > Tested on an ASRock H97M Pro4 mainboard (BIOS P2.30) with an
> > > > Intel Core
> > > > i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).
> > > >=20
> > > > Fixes: c376a3456d8b ("iommu/vt-d: Remove
> > > > domain_update_iommu_cap()")
> > > > Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > > > Closes:
> > > > https://lore.kernel.org/20260929151832.80069-1-johnathanc@novasilic=
on.dev
> > > > Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > > > Reported-by: Aigeus <info@aigeus.net>
> > > > Closes:
> > > > https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@linux.=
intel.com
> > > > Reported-by: Tobias Laas <tobias.laas@posteo.de>
> > > > Closes:
> > > > https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo.de
> > > > Suggested-by: Bart Van Assche <bvanassche@acm.org>
> > > > Suggested-by: Laurence Oberman <loberman@redhat.com>
> > > > Link: https://askubuntu.com/q/1565093
> > > > Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
> > > > Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
> > > > Link: https://bugs.debian.org/1112627
> > > > Link: https://github.com/omacom/omarchy/issues/12550
> > > > Assisted-by: LLM
> > > > Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
> > > > Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > > > Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > > > Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > > > Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > > > Reviewed-by: Laurence Oberman <loberman@redhat.com>
> > > > Cc: stable@vger.kernel.org
> > >=20
> > > I would like to express my sincere thanks to everyone who helped
> > > report,
> > > test, root-cause, and ultimately put together this fix. Great
> > > team
> > > effort across the community!
> > >=20
> > > > ---
> > > > Changes in v4:
> > > > - Resending because my email client broke the lines incorrectly
> > > > Changes in v3:
> > > > - Minor update of the loop to only call risky_device when there
> > > > is a match
> > > > =C2=A0=C2=A0 to avoid warnings for devices where the quirk does not=
 apply
> > > > =C2=A0=C2=A0 (identified by Sashiko AI review)
> > > > Changes in v2:
> > > > - Fixed a logical error in the description identified by
> > > > Sashiko AI review
> > > > - Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
> > > > =C2=A0=C2=A0 DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS =
from
> > > > =C2=A0=C2=A0 include/drm/intel/pciids.h as suggested by Sashiko AI =
review
> > > > ---
> > > > =C2=A0 drivers/iommu/intel/iommu.c | 29
> > > > +++++++++++++++++++++++++++++
> > > > =C2=A0 1 file changed, 29 insertions(+)
> > > >=20
> > > > diff --git a/drivers/iommu/intel/iommu.c
> > > > b/drivers/iommu/intel/iommu.c
> > > > index 5a2e705a2f2e..4121656cb269 100644
> > > > --- a/drivers/iommu/intel/iommu.c
> > > > +++ b/drivers/iommu/intel/iommu.c
> > > > @@ -23,6 +23,7 @@
> > > > =C2=A0 #include <linux/syscore_ops.h>
> > > > =C2=A0 #include <linux/tboot.h>
> > > > =C2=A0 #include <uapi/linux/iommufd.h>
> > > > +#include <drm/intel/pciids.h>
> > > >=20
> > > > =C2=A0 #include "iommu.h"
> > > > =C2=A0 #include "../dma-iommu.h"
> > > > @@ -4143,6 +4144,34 @@
> > > > DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e30,
> > > > quirk_iommu_rwbf);
> > > > =C2=A0 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40,
> > > > quirk_iommu_rwbf);
> > > > =C2=A0 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90,
> > > > quirk_iommu_rwbf);
> > > >=20
> > > > +#define INTEL_DEV_ID(_id, ...) (_id)
> > > > +static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
> > > > +	INTEL_HSW_IDS(INTEL_DEV_ID)
> > > > +};
> > > > +
> > > > +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> > > > +{
> > > > +	int i;
> > > > +	/*
> > > > +	 * Haswell requires superpages to be disabled when
> > > > integrated
> > > > +	 * graphics is enabled
> > > > +	 */
> > > > +	for (i =3D 0; (i <
> > > > ARRAY_SIZE(intel_haswell_igfx_dev_ids))
> > > > +		=C2=A0=C2=A0=C2=A0 && (intel_iommu_superpage !=3D 0); i++) {
> > > > +		if (dev->device =3D=3D
> > > > intel_haswell_igfx_dev_ids[i]) {
> > > > +			if (risky_device(dev))
> > > > +				return;
> > > > +
> > > > +			pci_info(dev, "Disabling IOMMU
> > > > superpages\n");
> > > > +			intel_iommu_superpage =3D 0;
> > > > +			break;
> > > > +		}
> > > > +	}
> > >=20
> > > One minor suggestion: could we return early if
> > > "intel_iommu_superpage =3D=3D 0"? For example:
> > >=20
> > > diff --git a/drivers/iommu/intel/iommu.c
> > > b/drivers/iommu/intel/iommu.c
> > > index 4121656cb269..2b9e6351d56f 100644
> > > --- a/drivers/iommu/intel/iommu.c
> > > +++ b/drivers/iommu/intel/iommu.c
> > > @@ -4152,12 +4152,15 @@ static const unsigned short
> > > intel_haswell_igfx_dev_ids[] =3D {
> > > =C2=A0 static void quirk_iommu_no_superpage(struct pci_dev *dev)
> > > =C2=A0 {
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int i;
> > > +
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!intel_iommu_superpage)
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 return;
> > > +
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * Haswell requ=
ires superpages to be disabled when
> > > integrated
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * graphics is =
enabled
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 for (i =3D 0; (i < ARRAY_SIZE(i=
ntel_haswell_igfx_dev_ids))
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 && (intel_iommu_superpage !=3D 0=
); i++) {
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 for (i =3D 0; i < ARRAY_SIZE(in=
tel_haswell_igfx_dev_ids);
> > > i++) {
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (dev->device =3D=3D
> > > intel_haswell_igfx_dev_ids[i]) {
> > 	&&
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 if (risky_device(dev))
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return;
> > >=20
> > > > +}
> > > > +
> > > > +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
> > > > +	PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16,
> > > > quirk_iommu_no_superpage);
> > > > +
> > > > =C2=A0 #define GGC 0x52
> > > > =C2=A0 #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
> > > > =C2=A0 #define GGC_MEMORY_SIZE_NONE	(0x0 << 8)
> Hi David, hi Baolu,
>=20
> of course I can move the early return for intel_iommu_superpage =3D=3D 0
> from the for-loop condition to a separate if statement before the
> loop for better readability.
>=20
> But before sending out a v5, I would like to understand David's
> comment: what is the motivation for merging both if statements? To be
> honest, I don't see how this improves the code, because I would still
> need an extra if statement to set intel_iommu_superpage =3D 0 when dev-
> >device =3D=3D intel_haswell_igfx_dev_ids[i] && !risky_device(dev) .
>=20
> For comparison, the suggested approach would look like this:
> for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (dev->device =3D=3D intel_h=
aswell_igfx_dev_ids[i] &&
> risky_device(dev))
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 return;
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (dev->device =3D=3D intel_h=
aswell_igfx_dev_ids[i]) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 pci_info(dev, "Disabling IOMMU superpages\n");
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 intel_iommu_superpage =3D 0;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 break;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> }
>=20
> compared to the original approach
>=20
> for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (dev->device =3D=3D intel_h=
aswell_igfx_dev_ids[i]) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 if (risky_device(dev))
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return;
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 pci_info(dev, "Disabling IOMMU superpages\n");
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 intel_iommu_superpage =3D 0;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 break;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> }
>=20
> > > If you respin this as v5, could you also address the findings
> > > from
> > > "./scripts/checkpatch.pl --strict"?
> Okay, if I understand correctly I should remove "Assisted-by: LLM".
>=20
> Regarding the checkpatch.pl warning about a too long line in the
> commit description: I believe this is a false positive. The following
> line is 74 columns long, which is within the 75 column limit
> documented at
> https://docs.kernel.org/process/submitting-patches.html=C2=A0:
> for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers th=
e
> problem
> However, checkpatch.pl seems to count =E2=89=A5 as 3 columns, presumably
> because it is 3 bytes long in UTF-8 encoding.
>=20
> Best regards,
> Tobias Laas
> > >=20
> > > Thanks,
> > > baolu
> > >=20

Hi Tobias, Baolu,

The early return Baolu suggests reads better to me, and I'd keep the
nested risky_device() check inside the match as in your original
loop; folding both into one condition doesn't seem to simplify it.

On the checkpatch long-line warning, I agree it's a false positive
from the multi-byte "=E2=89=A5". Writing ">=3D" instead would sidestep it.

My Reviewed-by still stands for a v5 with these changes and this has
already been well tested by multiple folks here already.

Regards,
Laurence



