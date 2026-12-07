Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796631999;
	b=xwlw7GlbaJHmu1EwIYtW24iKE178MQa8P75OxW2YE0+A1nc1/wLbHnemLpRjLugmWPZz
	 k3jv79TYa3pjCCOu5m0vrUdubYciCE0G+h2qOQwjlg8EG1j8+gf7IegQOGv2HRRddq/MV
	 sfDlR86JSM8y7VsKMfTnovzyKIwKF5gB44Qidge3Ya8vO0lroOB/0u9LNwXMNM3rWqT4J
	 byCI2JIeMEiWyTbtW1ytHUOpzwdq2OT26s/cHOQnvF9q0Qsm+plx9VD9huZQQDNhCXBB6
	 c0PU3W/1vx149e+HlDVamjEWbqyXgDaPseb5L5TkJBTaAiDIMpN+7vD/pzq5kNTc/Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=En9lftB87gVagcDuLYvgKlwaPD3dvcpsOib9BUeFhOM=;
	b=BHrBrhM97fqdowf7tRXbbId3tRj91y765LLA2GrHx8v9cQ9wDxLcTdXLuMeqSiuUYOeG
	 0ojZgASi6jvcr8Zzk7XGcPdz8nNM30TV5g1Zj00y73T0qLZcJsjiOY5o1c/hmO3EZZrJG
	 b0Z5vorC6y36XHuVDkReCl/Vu4crXTaYyeq9/FcWgMNRBuJ/qySTOKDKTQGrG7xwHCVgk
	 F/fPSon8nG2QV+hUm/VyQ5R0rHYkrRsfXRa5SkCq2jdc3cQikC9VgYnqXB3VHkD/Fi1y8
	 TQ56x+Q/HYvNwcePWCZotUFwu79wZXVOYg69hSSicC0wa1N3fSMdYJLl99bs1JbU7FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChHExibH;
	arc=fail smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33654606A31D
	for <linux-ide@vger.kernel.org>; Mon,  7 Dec 2026 08:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33654606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChHExibH
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so3341346a12.3
        for <linux-ide@vger.kernel.org>; Mon, 07 Dec 2026 00:26:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796631998; cv=none;
        d=google.com; s=arc-20260327;
        b=J2Q31yYRui6Q39cftuPUqp6X2jqY6ybzPVpKd8s/UUT8Lhmvz1tJFMIDMnNQma2UUn
         iHSrvz+VP+oV8rTXGtKzDQSN+Rj0m0oJcylQjFPws5wKTZJRrKgEefdFcbwjepQZIBHx
         KR9rLwpZOKD60efUec+0BoNdh9ea8j6e1OExuexLjGiiUsHtHpnLfCI/SQ2uhC6EkmfH
         ZZqIuDAHwDBm4JfdenPvx4nwhtzRXENgmKAtOTba/+UE0mHBA/nQU7Rtb7XeFK/ldDYY
         N5etUQcHCCBhc0RACaRDKjiUym32L/OSEgyd/UBM0HXH7lCtZPUHJKqTUVWkx1tBbDv5
         2CWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=En9lftB87gVagcDuLYvgKlwaPD3dvcpsOib9BUeFhOM=;
        fh=IcJxWNZG7rI3S+bYLzBMRDaIWUrLQ4bfo3x/LAGbktE=;
        b=S8er0rj27llCM5tuKYZrWnTav0f9Bam9n/CI8TOpJ8H41lxvXxtZDivtVtVGKq2LW0
         Zg1sIG9bggimr4TPTXdSmZbrWNvK6wrhlcdNjrojAZic/cyJSliA5+ocugcgiCZ6s1wh
         dTixkw1X2+VJ0F9CjHXy3WLPq7lNo+4XZ++BEuFerX3ONg49oaIuk6JlCdhduHKYSPw/
         6WaqxeyEPiACo6u3plYw10sk97+3o6QBcelf60R/9vpEIeYObYV/KHnzjakjmbU8WNLz
         GBz7DjyKd/rp5+alugQ24f2hjWouIiLDwE59mug9EH+8PAcwqdny7Ix9iydQ4SYodXn+
         +Xwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631998; x=1797236798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=En9lftB87gVagcDuLYvgKlwaPD3dvcpsOib9BUeFhOM=;
        b=ChHExibHtba+ZIcXuW5DwqwW5QTR9ErXfDduHdQcGlv6GMjw1Hd4c7ccLp4EEJeR1T
         w8TJw/lZZBM6N9CAaN/FfNNrY2S3fs+PWRVMzurS6NhtzQ5udEnMYQ77dcUE/koRcI53
         OzDPIBI+klaKSsYiV9AYqPqSmNPFPQ1Qmv0z7ueXf3M2nnUY+ImUTgpQ+D8O7BqRDjAJ
         q5chtN1dPjaqmQTORggn8DnpICLCudnrhEJwKmiXE9DfH8Z2uRJnH46g4gqT/r8rsrhN
         p+Vy+NsRhnOpuRPwQGyVyUAJSxiXOZrDjIIaXgweyfksZ5Qw8buGTOOMeaB7KsclIcUk
         74NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631998; x=1797236798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=En9lftB87gVagcDuLYvgKlwaPD3dvcpsOib9BUeFhOM=;
        b=jJ2UlJGkB3p/hhDOynIhVt5SFrosTdrluPeRx2V0kZ2eh1n/3djUM8weAHdnkMz4Fz
         xOqza6wvkKDfqgCNqsZCdjihda8hKQeuaxkqvtpjpKNnKo5HHWC3Z4m9xBQXROSSadie
         laeYPlvseQ7qN0K5sNMRoV1HxjJRQ+kP9lTMjKto2XJQ2dV0ks1nMIdaKnsUFAzAXAzD
         wZtM44Rw3yg1JgmcWqTO0H9HfMAkEVj0jpV0+ND9nEdURLOz0bdP/4A633WXgF0OvJC2
         AHECiXJ5FTbCcWuDkmnCaRrNnsc6O+U82jE6U69fEaqP6dl9/BfssVSjarRQDeNn/U6U
         0A9g==
X-Forwarded-Encrypted: i=1; AL+hErEikIU3zVKOH1GX82d/cpAIReVnjPK7ihAeOKeDzrGsvDRaI9By67vzD4/LTd4W+ii8ydLeE4X44Nk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCdwXK+CwGsvtUlvU8AyT5nONUvLgVnwc7eaEHpzFZ8Qs782AH
	qZCutYPSyZAPaquwE45CstR1V8Vh9Jt4k5dMLt4IB4mNDOYjMJH0Rb/2uFhaJDQFsQT3WO/wuk8
	5Y+SYenstXcxiwtzSYoUq00Qw3BPLSoo=
X-Gm-Gg: AZFdTZdfRTBLfPtPMYXsooCu2bsQwVxHeRBO1DAdz7XiQ7HwyDOfBxfygL3iMPoSBM6
	iGQP+Axel1BNeRPgeP6bIl99lPbRXu3sCe8VHO5ijBnpUpa3z81+JkUUByiCgdOaFJbEIyQGhpA
	OxAnzoWtMeh4ui14bo7LclmSJhmJIRp6wf79tM6Ea+1zDT26JHUlXCHkwHbkOLxApvDi4cnfo1V
	RUMnkpbWoJ8HvLRDp2RRiLNs7ORQt0XIx5GbJlEXiFIwV4A5QHOcVtbnND5iqN/gP5h1SoEPO4p
	kKGSwptLEyb4jloLFj08rSzy9xAt0jg2tLCP99SRWUNjZh34LC/2U2RU5THbACCwR3aN9gR0ypv
	aYddlkbTtKLFcBd0F7kU4dhrLYDqZbFt57pQLdNbze5yN/FvYf1M3IwkdFICKMjqv1XTs
X-Received: by 2002:a05:6402:510e:b0:6bc:91a2:2d24 with SMTP id
 4fb4d7f45d1cf-6bcc1643a4cmr7350501a12.11.1796631997334; Mon, 07 Dec 2026
 00:26:37 -0800 (PST)
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203141140.1480089-2-cassel@kernel.org> <b1a52a13-02d0-415f-9964-63445431f896@kernel.org>
In-Reply-To: <b1a52a13-02d0-415f-9964-63445431f896@kernel.org>
From: keyborad hero <xiaoshifeng521@gmail.com>
Date: Mon, 7 Dec 2026 16:26:23 +0800
X-Gm-Features: Aa3M54qkic7jSMio4z3NV5cIBnlXXjtmqjNh_vgZ6hPZJlvzJx2RURlbTRnXGgE
Message-ID: <CA+Yw5VLfBjfM=XMg90uJzKJSDXd_yJiXeCsXGbh8TGmuuO0x6Q@mail.gmail.com>
Subject: Re: [PATCH] ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>, John Garry <john.garry@linux.dev>, 
	Johannes Thumshirn <johannes.thumshirn@wdc.com>, "Martin K. Petersen" <mkp@kernel.org>, 
	Hannes Reinecke <hare@suse.de>, stable@vger.kernel.org, Jens Axboe <axboe@kernel.dk>, 
	linux-ide@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

> - { "INTEL SSDSC2KG480G8", "XCV10120", 8191 },
> + { "INTEL SSDSC2K[BG]480G8", "XCV10120", 8191 },

Looks good -- the glob is the right call, the -KB part is the same drive
with a different form factor.

I can't give you a Tested-by for this one: this is the boot disk of a
production box under change control, and I can't boot a self-built kernel
on it. What I can confirm on the running kernel is the boundary: 4096 KiB
reads time out (Emask 0x4, hard resetting link), 2047 KiB is clean over
long runs, no throughput cost (383 vs 388 MB/s).

One thing you may not know: 6.17.13 only has maxsec128/1024/lba48, so this
isn't expressible there -- it needs the generic table. So I'd expect to
retest this on a 6.18/7.0 based kernel rather than 6.17.

Don't hold it on my account; I'll follow up with a Tested-by when it
reaches a kernel I can actually run.

Thanks,
XZY

Damien Le Moal <dlemoal@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=884=E6=
=97=A5=E5=91=A8=E4=BA=94 15:44=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/3/26 23:11, Niklas Cassel wrote:
> > Commit 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP") increas=
ed
> > the default max_sectors_kb from 1280 KiB to 4096 KiB.
> >
> > INTEL SSDSC2KB480G8 with FW rev XCV10120 times out when sending I/Os of
> > size 4096 KiB:
> >
> >   ata1.00: exception Emask 0x0 SAct 0x7fdcf806 SErr 0x0 action 0x6 froz=
en
> >   ata1.00: failed command: READ FPDMA QUEUED
> >   ata1.00: cmd 60/00:08:00:70:5c/20:00:01:00:00/40 tag 1 ncq dma 419430=
4 in
> >            res ... Emask 0x4 (timeout)
> >   ata1: hard resetting link
> >
> > INTEL SSDSC2KG480G8 with the same FW rev has the same problem, and is
> > already quirked with ATA_QUIRK_MAX_SEC, with value 8191 (sectors).
> >
> > Instead of adding new entries, extend the existing SSDSC2KG480G8 entrie=
s
> > to also match the SSDSC2KB480G8. The SSDSC2KB480G8 keeps
> > ATA_QUIRK_ZERO_AFTER_TRIM, which it previously got from the "INTEL*SSD*=
"
> > entry.
> >
> > Reported-by: keyborad hero <xiaoshifeng521@gmail.com>
> > Closes: https://lore.kernel.org/linux-ide/CA+Yw5V+C-Ok0OHWV-9AfbSf+EejH=
54Z=3D0aSQgmmcGKjie5KM6w@mail.gmail.com/
> > Fixes: 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Niklas Cassel <cassel@kernel.org>
>
> Looks OK to me.
>
> Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
>
> --
> Damien Le Moal
> Western Digital Research
