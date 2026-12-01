Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156107;
	b=5JxCokYYJMhcTQwPVZpBf1MgKp2ND31JpDzL50oSiazpoQK1FoImphn1T2YRypUhVrJB
	 RucqO5ZtdeFfbfUHQILEQNHDMqmdx/uXojKL64bGyuOi6BkNTxnXu/KgUkdDyd35oh6Tw
	 NCSgkPqJJb/zXRIjFQ2d8zFrAElc20NW7N8/X1wNYSSKTCSIEXDALT0kRplD7q/kviVaH
	 FoFsuN6iWLjDKBYdWWHIu7YDCsfnDRlVYFX6E1PKbCTrw3IiPBa7R+Pl6cMFPd66WFxQN
	 cdDwtnYPut38yMt/MCqmNx0nEcxmshtdxkJbu3Bywea4XpVLE5wxwrdSyCqZBnjP54g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156107;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=grFAmn4OyMsmVr7/CFRDUrEyds+ZEYDFkscRxxwL9BA=;
	b=LA7v/XowurVxNbfHHUJfsyRTQ4GtNMSNCFHruGBTON32tKb7i64PIs7O8LxYJcQGQFMk
	 +uczjlIQ59im0/AjPR48rc+rrgOCdLYdqm525PEGuJ31gMw3lMBU2QaeChH0d1jBT8uCT
	 HUtFs9UcI4c35mGnviMc3JIx3Vi4D46eOZs+jRX6nkhMXuOclJxiAUu4Y5KtNAR995VbA
	 1rKgY83UDEJcv+DhpyaXDy4P9duSFAZXrEuldRX3e/ndChQtCndaGQll21hu39GhWBIwy
	 LfBgWpssIOXXPLW274nj1Bosde9mUifwxvrleiBDESkiTUSl00HCCnfNjmiT4MJhplA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD991606A333
	for <linux-ide@vger.kernel.org>; Tue,  1 Dec 2026 20:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD991606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso1503380eaf.1
        for <linux-ide@vger.kernel.org>; Tue, 01 Dec 2026 12:15:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156106; x=1796760906;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grFAmn4OyMsmVr7/CFRDUrEyds+ZEYDFkscRxxwL9BA=;
        b=r92EEC7Y8Tbxgh+Bd552ACJbeQirCx5tZrKCs7wexM6qaykamCkssQTNlnv+kGWYI+
         kNlU51QM1Z/XI2mqgSqYuUV0MBsiVEr1Tiu5MGu/HdqTc6dG/m0PAJ1ZyEZ/0vpd8TmN
         AE6bas1BH6q9/+9GeDInI7hP/CIaD4xOwUFkTAg/eahIbZiVn+bznQSNqPby9ME99sfI
         hPcULrdzzdsdYo4WNNNnFGLn5cjYr9AlZXcM/j9zd17lxuGnEuPVJVaqxJINK9ltPfwe
         racJPlWVpv6CGuhSzCQ5KSwWuX9I8bIJq7um/C5s4QIe5h3fvnXV1Xo1lKqrKTNcpxpO
         YGTg==
X-Forwarded-Encrypted: i=1; AL+hErH7e836FEVZN+rjw7JkqWsbGB9TESiIuSBs9AM8xRLP0D3xkh2tqTpKwDCReYHQoefDllkk7UGZDVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QKa7lSjg8tetG1bfzGN3Sx6s7PXfD+PW5TCrUAIGhXiKtLz8X
	RTodv1D41uSRJ2rhJ7Hj/sqCm4aY1t1kg3Z8O4+h1j9o7haJCElERmBW
X-Gm-Gg: AZFdTZcA/oUNgj1SnnG9EQMS4418fjeSv3dkbXBwBnkF3SP98gA/oNxe3naAPNTmq6r
	MmEDVpqWf7/rHCVIvVp6fqDgKmIu+DLGs+llIwsxA2IM2K7IKgmadZ0+3yEHimC5B0jiomRjaUG
	Cso90K1ADewL2DputomPNDgvi43ZoPhPXqT8cJqY1f1RufbYmBkWuDCN9uRFHoqSyWQNcfjXBrm
	u9ZBmIidue9UqDTxQkvo29e5cXbvim7nwMyAzP8LJVWVa+R1TV/Pn0GH8t139qOP1lPocr6JXG1
	lEQWNU2ft7jPw2pFugcAAuNXC1aUnDqb7ziTbxUFmRlaACYAb/rcQmBQIN5K+4/fIwGQIA/xXx2
	v+hEwZERA+VHbpO46ykcoYCokJdgPo12e4cKmid28ny9DBC8kevvDPCy/gsv+mA95x88chbhbID
	p/kfkV/wi/IChoal0/vJynvVRuwNnuCzSQHMnZ+byVBJYrmkqQx1cYZPx+DL+FCmJBa5y1IEtFk
	lHU1SDfB+m8fbfKI8V7FU2moLI54BOfs65IuR42LZpraz5IiGFCyJNdsYXXR0L0RUzgI5lrZyYe
	Bd5qgq/eiT4dZCQr5dZN4qKi
X-Received: by 2002:a05:6820:55d8:10b0:71b:85a5:c1c9 with SMTP id 006d021491bc7-71b85a5cd11mr13215180eaf.48.1796156105717;
        Tue, 01 Dec 2026 12:15:05 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:866:d34c:147f:96d5])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm28575155a34.22.2026.12.01.12.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:15:05 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: "pstanner@redhat.com" <pstanner@redhat.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI resume
Date: Tue,  1 Dec 2026 14:15:04 -0600
Message-ID: <20261201201504.1308278-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <022e98e0c153e1e306fd06bf9198c25f32645389.camel@redhat.com>
References: <022e98e0c153e1e306fd06bf9198c25f32645389.camel@redhat.com>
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

On Mon, 2026-11-30 at 14:00 +0100, Philipp Stanner wrote:
> That's evident from the *very* verbose commit message, which I think
> should be slimmed down a bit  :)

Fair point, thanks for the review. v2 will have a much shorter one.

>> it would need a pci_is_enabled()
>> check in pcim_disable_device(). I can send that as a separate patch
>
> That's not a good idea. This intertwining makes the API inconsistent.

Understood, I will drop that idea.

> So will pcim_enable_device() still be called somewhere else?

Yes. The probe-time enable stays managed: ata_pci_init_one() in
libata-sff.c (used through ata_pci_bmdma_init_one() and
ata_pci_sff_init_one()) and the probe functions of the other drivers
still call pcim_enable_device(). Only the re-enable on resume changes,
so that it balances the pci_disable_device() in
ata_pci_device_do_suspend().

> ata_pci_device_do_resume() is used in 28 files. Will the parties other
> than cs5520 be affected by this change? That seems quite likely.

Most of them suspend through ata_pci_device_suspend(), which disables
the device, so the enable on resume matches it. The exceptions are
drivers whose suspend leaves the device enabled: pata_cs5520,
pata_triflex, and the broken-suspend path of ata_piix. ata_piix already
skips ata_pci_device_do_resume() there and uses pci_reenable_device().
I missed pata_triflex (sashiko pointed it out); v2 will handle it the
same way as pata_cs5520.

> That change looks suspicious. I would expect it to be unnecessary if
> all that were changed in ATA were replacing the pcim_ functions with
> the pci_ ones.

pata_cs5520 does not disable the device on suspend, so any resume path
that calls pci_enable_device() raises the enable count without a
matching disable, whether probe used pcim_ or pci_. That is why its
resume must not go through ata_pci_device_do_resume().

Moving all of libata to the unmanaged API would touch the probe and
remove paths of every PCI ATA driver, so I kept the fix to the resume
path. Damien, Niklas, let me know if you would prefer that instead.

Weidong
