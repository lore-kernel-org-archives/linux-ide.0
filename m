Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030219;
	b=wrq82uElMRRjc/CotQro+ynenZA7/OyH8hVq/CfT8U4Ecz8ZN+v38kqBcf4X652RFM1Q
	 KudDm969V66U8WGyvZC8M5lYZz3VERGc/+aJ+fwzqU0C8xZ23kRABfNzg7RioKaRXdFJW
	 FcTlXBwebD5f3EczMdD3c+/9rpF7xmzdraZbEIZMZe9m80oixt/Wf0aknQldCnP27rEjg
	 SMntwSfpbpw8bdVbBzHjG+nQB4f0jevv7KxzbHBbRb1P8Xrm4hwu5Id4s6aVG2U+AE+6e
	 QiBqxbp7ol7MA+o/w69Ui10MzCcRiUfovTa5euHPqZBg+5F6BnHyR4SBSk9kdc2BgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
	b=qr8xD2r+xwm95EL7QapgdxTjxH8IM0GlEcZYGs3A5OL4JErrju2pW78+8YBg8zKHboAq
	 c8G5T9foDwm82SMIrB4fi7Tq0Bt9CosrGdWUW3sDKjIRve7F5yVP6+OZZwGGkQvSibIMy
	 g2VwsiVeQZRMamnbBw3ufkSFJfvUq0yecfd0HSzPMGcGyMtokAUh4iMSvxbxoCbEoP29c
	 1OWQXDO06ScV2A/in+/3fMnJ4TcE4kyYwFUw40J6/isVcFFQq84gzDO1/2jJ308FOYrR/
	 FTobJpR31ovR6FZ2sNcy5vTz6AuP8wu1O7DsuBqlyPHYW5bnTuO/HXFXV7eGAHSZh0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yu7AxaRz;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EC4606A31D
	for <linux-ide@vger.kernel.org>; Fri, 11 Dec 2026 23:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36EC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yu7AxaRz
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so221926966b.3
        for <linux-ide@vger.kernel.org>; Fri, 11 Dec 2026 15:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030217; x=1797635017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=Yu7AxaRzbUGn+Xd+wg/f/9t0kcUMFsClvw8tfwn0LKJdDJ8IJ+DOs+TmHERmd7f0tR
         QNIUAU4sxeJdvrL2n0h1P1+osmCfFZLGRUJfd0OKn3TNBMW5sZkHOn384H6dNB82OJg4
         p46wyRl76j2EgXb0HgS+8ktloY6xQ80f4YF8Okh4gXDvOCU7wsyCiHgR/OvH8qh6R1HN
         2Qk505MZrjTxX9Igi8rqA/Ex47MM99AOC/7vPgc23wLDLjCkGTYno1joIplHsgDEKSoA
         g7aBoR0yHhQ2BQwH5EOx+losSptOTWaw/y06Sr4ocCWIZJh0Ra2XaLJ1FbXiJ7/5QdAq
         ny6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030217; x=1797635017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=jdgYf337PCBwWd1HMfFOYyJ78yaw7aoGvEaJsaz23F1Bbo36oSnmNnN5JrGzh5uK+6
         xv5dloHag6FzIniCrXFB1yexjcCJkH5Rsx2hcHNbXVqjhU+D9DP7QH7vwhbMcjIsyErx
         C9c2oTNzRceZgJHIgFsZqo6VGtyagWeUyF+o8sQaxJbTlEzlM48cgR02JVEUTqmHaJxN
         hm0T/MRmE6bEhrvMlhnzMy34gIQfRW8W+DpdppnU/lzSChzluymYq8+HSP7NS9y85fLy
         rAe1foC308oE3CY+fs4Xx5cKKQMgSoWC26+F+wBZeqtdry8Z7armuiayiW7xxVslBab6
         f1Qw==
X-Forwarded-Encrypted: i=1; AL+hErFAXTEi8aOVpNfyxr5e2gUGjd1PfDgCIYkCBTnHftcufWZ5+yGu5wvkeOxTJ7FzUlMPFdPfgC4uKQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8+PqFWNft9CxbzeLboctxxCK4sMlgTcJI7agd4Esr1jPVFUOO
	O0TolkPcbY4z/GwY2xUYgaioKpTakGm8FQiQV6MOa0ECi5rtYz/reaMv
X-Gm-Gg: AZFdTZey7e9tExumAVmdo+91ouGFX0QMoUbgglkA4lBriIuN7eyw9kew9WnuJhSD2wB
	3O881BFtCvH5qyy6Gbx6cqxIVHnS4rDyGuxuw4YsALgLi2du3dIau9RgcBJv2FaEsfYXW9qBTQ6
	GvNyyAuTK0BqorzQxe9qkIdxtN+TYVxcai4iUJ9QgAeY2COIkCrzfBPd9kYGzLTmljRbS+0Ff22
	+NlUe2k09ut2KykH8qvqpwZZ91uI0Ij5D/ecZu9XahJj9+rT6Fkce+kiPU7XjwQKvUSZhALDzEF
	TYui040RcqgK4DFNtDER++Zvo7HJDVvD4WVPvlFu9uZmUplbMs5zxKUrVbPGmK9HACvGLi6Gd7I
	wBTbl8zFvCmMMtBK4k22nWzm//zTjeACBnZQyQOgdZfgAWltLr862Hy6iew4C6Ca2wrwXRkoM2U
	AYgeJrIBlpEL9elHns7MfT3NzpBm30gONFtiZSP89/C1lUWChhQqz+jbXVxAJre5WYfnMsZYrln
	hCOXzsQeI9Kl+DbK/+z7Ui7i65ZugwQ+Fb8CKoG+HIrtaPa+c2CILG8On7vDMbaTHnsavuRkU49
	0C31W/IxuGszLHmiA/KC8QNOdHL8hwQtXjOPkaNPEWrgxcBdLocd1Vwx0jvPodCvGXxMpHNFDZs
	=
X-Received: by 2002:a17:907:3f1c:b0:c55:c418:4c30 with SMTP id a640c23a62f3a-c55d1155e7amr295155466b.32.1797030217287;
        Fri, 11 Dec 2026 15:03:37 -0800 (PST)
Received: from lfs508-Zenbook (83-238-211-118.static.ip.netia.com.pl. [83.238.211.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae8b0sm130200966b.55.2026.12.11.15.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:03:35 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: Laurence Oberman <loberman@redhat.com>,
	linux-block@vger.kernel.org,
	linux-ide@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Johnathan Chan <johnathanc@novasilicon.dev>,
	=?UTF-8?q?=C5=A0imon=20Posp=C3=ADchal?= <70sp@protonmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Baolu Lu <baolu.lu@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	David Woodhouse <dwmw2@infradead.org>,
	Will Deacon <will@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Aigeus <info@aigeus.net>,
	regressions@lists.linux.dev,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when integrated graphics is enabled
Date: Sat, 12 Dec 2026 00:03:17 +0100
Message-ID: <20261211230317.809355-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> Since booting with intel_iommu=on,sp_off avoids the problem, disable
> superpages early during boot with a PCI class fixup when a Haswell
> integrated graphics device is present

Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
this patch, booted without sp_off. This is the AHCI case I reported in
https://lore.kernel.org/all/CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com/

The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
superpages"). There were no DMAR faults or ATA errors using the fio
reproducer (30 s, 12 GiB read at 411 MiB/s, err=0) or with a 4 GB
write in 4 MiB blocks (dd bs=4M conv=fsync). Before, large writes on
this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
ext4 corruption.

Tested-by: Łukasz Sobala <lsobala1@gmail.com>

Best,
Łukasz
