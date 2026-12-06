Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588695;
	b=0qAzMJdkUQwk56olKUaQxBsAeBfqsXskbmzwzfMW/Y0UDZ2U52nj9VeOAWrKcx7IiPgX
	 WIy/Qw2k/MucrnuX2ZIsNJs4Rea1WBUqX+ymx2242TZ206XsI3XDZ1tCN7T4pDvgOyFyx
	 X1Nc4hSvB0o5H/TRkIlAPQ9K2s0WCBIcKojnsMWKjov9u84K0NXyJ0WadJS+L21MOmgTt
	 0z2iigsOolZvPrDLCAuEI+otYlKPV4PxFa9U+cKLBe26sCSoloKSwmQLGOhheKf5fKsSF
	 Otmrg8dUZfdbvnMzuJpkNtCYHe6huew8EUW1ecwOl+ffqpht1VGq1aXYqNZ4poDZoGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588695;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=t/XtdlvN7Wa7mqy7M+UlrfGsH63zqeG7+7eIUq9g/vE=;
	b=qWxsZtMjiFttlyEvpXS+gOlgE8fdXPOSCmMx7f2fVKPZO8SYB9ukuPpWbUHrKxAHZ9Lk
	 XQWkXnp5fkAVhleWBDzy481uWY1bEZZrLCaicfLCQTRimHM0pjX9Bv8mXXYeWQtQk8/ek
	 bWft0vIR3VsrOC32vTazrYrjGHBDeHBLm+TT2BmXdAVC+FGEL6MT5AIo6EgIwIr9l0iT5
	 f2bCs3klTetAiZNYC04GgZZkMSx9WpiI4+IaPByluXfOuVvWdyIaKX2Oiz/Bk58iZ/tcf
	 aweZc81yYhXpbtCCsqbtZPVNLk1LHfvm34qcJCqdFc7fDQpL0Z2EYpj/THqpxKxPQ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869F1606A32F
	for <linux-ide@vger.kernel.org>; Sun,  6 Dec 2026 20:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 869F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so1176129241.0
        for <linux-ide@vger.kernel.org>; Sun, 06 Dec 2026 12:24:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588694; x=1797193494;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t/XtdlvN7Wa7mqy7M+UlrfGsH63zqeG7+7eIUq9g/vE=;
        b=Lz7/ixk/0N4uZwc+Wu0K5/1b8DI/2tWSulPn77MfsqblVrfSyePIT1rmR8exTGqdNt
         GPPT5FbwTkAmeZYXbPXOfL5Fm1gnc2rDsVwPYxedl1PK9tLZs63+9EsuAyKIbe/ixKnJ
         +/40YBLsf2ErrWZQOmWRd546mR+hIkK54IPzWp3Qz12iwJA8GF0BlroyqbRGWdJ/8Iub
         BnVIrn1gKT90QU8XyXqktBx50h8kCu/I8inj9CNrtZG4+/71Qby0C/pMHafXiIWritu/
         o09Nohuyyp7eB4Wkki1Yz/5mWRFVzIz3zePZsTO6Tf1xgHL9Yp5dO1OhKWh156dCsO4C
         BlDg==
X-Forwarded-Encrypted: i=1; AL+hErGpdbgdgA2Qiw6f/AyGwzHn6Ez91awxrJ+HmsCnvxZ1z+RRT7fLuglPE7Rnux2jXlnB2MCDFSUkePs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtlPNF/DQxi+OJQ5h+dofOjFKMi8xUFBph4vjpprzS8C2XGnz7
	3QqmZ0HTH1BiDPTkVEL3KqMtfFSr/0PXIULESc2Q6G90dqguDI4RrGHRL61oJ4L0
X-Gm-Gg: AZFdTZcH0wOZZVKI2HPn9c+d5ybRh7T9EZ46j0oXFdcFtmOyaGM++w33OMKZcxPgBG+
	kehHBxC9YlYOjF5DQcrMMceDhdywfoFFHHjW7ZM+DokTfp35yH6oYLyNSYgbz2efJ6VseezTHes
	lirru5PygyYcfwFKZn0N3bZizv0dFOB0k1X/m2yMrznJ+icCkABedhwKd7/fAk5LPm6j7lsqYt1
	Zz7HjB0Vp7U0x6J6Gt4Ab0sk+2KgxnFcB46cCJM+CpIA0k4hbrJv6UJjMQbPNKDk3ueRVj0JmIg
	Ul/yGsbGe795OG4rJt+xFzvsP0jyEonpmCQQAyxeoFHGvAAfd/yZEca9CsjAKDu5UzrCsqRD4on
	9VYe/1AS/LJWIIGrN3Mb6Nfm9uNYV1p+mYQA3a4DWIC3G+HDGJu0A5IodG/0n5Kfe+/vHbDb1S9
	VYZJfo05XK0LWPAYGQHb9BmpeKrRFkhcVfKd7kDsUrnBTJXHjfZZ5BE4qvzgA/M2H+kcTAqogi9
	fR2SMxInfe1hXqJUXXqO94sn4IeBUCS8n9GdXC5bmkhDStHkxmWUODs1QE1Re3Xny1tEKroSvtP
	+ghScvoKBEJRcejvyuZQXQbNpJssZAIWOUuGYpfp8oKOvgtLD0KKNlah1lrpFkey0SyEBg==
X-Received: by 2002:a05:6122:c8d:b0:5ea:bfe3:6035 with SMTP id 71dfb90a1353d-5f01d0ecefamr8093862e0c.8.1796588694405;
        Sun, 06 Dec 2026 12:24:54 -0800 (PST)
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com. [209.85.221.173])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dd2de9sm4084702241.12.2026.12.06.12.24.54
        for <linux-ide@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:24:54 -0800 (PST)
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0102a9f51so1403512e0c.3
        for <linux-ide@vger.kernel.org>; Sun, 06 Dec 2026 12:24:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGe0azxU6XW6y3OgJ6VPisG2OEsLSavGufi0p5C3dxfs4CYZXS+Ohbbm0jcOVbzJPC2OYiZvnZP5WY=@vger.kernel.org
X-Received: by 2002:a05:6122:431a:b0:5ea:9ec6:72b1 with SMTP id
 71dfb90a1353d-5f01d1756femr8243891e0c.23.1796588693875; Sun, 06 Dec 2026
 12:24:53 -0800 (PST)
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111163735.227286-1-p.pisati@gmail.com>
In-Reply-To: <20261111163735.227286-1-p.pisati@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:24:42 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU8FDeKGPXT6npYPpZCMa+fwqVzE32TMYVjpuJFRTn_tA@mail.gmail.com>
X-Gm-Features: Aa3M54rK0EYgwdx2KmoQ4FAVKdyBdtDcGAzFLAurAdwFVOlFQPJeD33dgWAqjJ4
Message-ID: <CAMuHMdU8FDeKGPXT6npYPpZCMa+fwqVzE32TMYVjpuJFRTn_tA@mail.gmail.com>
Subject: Re: [PATCH v1 0/7] zorro: add a CS-Lab Warp 1260 MFD
To: Paolo Pisati <p.pisati@gmail.com>, Lee Jones <lee@kernel.org>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
	linux-m68k@lists.linux-m68k.org, linux-ide@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Paolo,

On Wed, 11 Nov 2026 at 17:37, Paolo Pisati <p.pisati@gmail.com> wrote:
> The CS-Lab Warp 1260 is an A1200 trapdoor multifunction accelerator: it
> contains a 68060, an FPGA, an ARM co-processor and several sub-devices
> hanging off them. The 68k drives the IDE interface and the RTG display
> controller directly, through the FPGA; the ARM owns most of the rest -
> USB, SD card, WiFi, audio, the Kickstart slots, the CPU clock, fan
> control and the board telemetry - and the 68k reaches it through a
> dual-port RAM mailbox.
>
> pata_cswarp, merged in 7.4-rc1, binds the board's Zorro device for the
> IDE window alone. This series puts an mfd parent on the device
> instead, hands the IDE window to pata_cswarp as a cell, and uses the
> mailbox for a first set of board functions, exposed as sysfs
> attributes on the Zorro device:
>
>   1-3  the mfd parent, pata_cswarp as its first cell, defconfig
>   4    the dual-port RAM command channel and the board identity
>   5-7  voltages and temperatures, fan duty cycle, Kickstart slot
>        selection
>
> The layout - an mfd parent in drivers/zorro/ handing cells to the
> function drivers - is modelled on Geert's Zorro MFD experiments [1],
> which were the inspiration for this series.

Thanks for your series!

> The RFC [2] got no replies, so its questions still stand:
>
> - Geert, does this fit where you wanted to take the Zorro MFD work?

Yes, looks nice.

>   Should the parent stay in drivers/zorro/, as in your experiments,
>   or move to drivers/mfd/? Lee, I have Cc'd you for this one.

I had expected drivers/mfd/, but apparently there are already lots
of "select MFD_CORE" outside that directory.

Lee?

> - Would you rather see the voltages, temperatures and fan in hwmon
>   than as plain sysfs attributes?

Yes please: sysfs is only a last resort. So please use hwmon or IIO.

> - Writing kickslot makes the ARM reset the machine on the spot. Is a
>   sysfs attribute acceptable for that?

Not really.

I haven't looked into the full details of the code yet, but perhaps
the mbox and remoteproc subsystems might be helpful?

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
