Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315832;
	b=tWiZMqdxO0PCv9XS8RMz349wf+reysRQpX2nDZ3TjZUPOY1DBfVQw7UTPe26vsPJWkNL
	 cUCSct6UOUkfdxx+I9s+Sk7dDsbFFAGtAq4dDatHtsW5GOj5ILOMqaVFsvAfgypJJmNqB
	 U1LozDcRW6qD6UUvfA/DQJyryBUZvm1FFWgAMg5TtGwkQaiMyifaqE09tKualjx+XUhbU
	 fKwJrG6LyNuJzJuvaIAOyHtHLEY0hRLXfeW5y28+Uli1y/nVwb7z8de60pN7qyqF9jd2Z
	 JvxkhamTVEnXCJVDLH9/esdN9YVlLvHvEsW8BFJWjbtDfeA6l/ex/i8S0rx3DnE2LaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315832;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DoqKgoJeurZzZX76kJQlTkVhG3ubkRIUsdsUnLFjGUE=;
	b=lphoIHVURPrPbKkuhoHeF0yQpBBaG1gthn18wQtUiqXAI42VYpUff62efRq8+oO546pb
	 Ygp5/tLZSWhqfYi55V/YM01UZacU9wGVuJ3sl8Uw2keh38aOxFVEWWdYmpnOCi1vVU+Ji
	 yEWJZ7nhpxf+zsjUAewZEhDfDgXZY8bTkW4PvmsyntXtAhLf0CcynAOoM4g+HP0Tr8LWH
	 YD5VuQFaEme27k7EOUZei67zBLw0GdmrnTpbiTrE5t6OwCu+zbt/III0OjRUWIBYRa89B
	 hTiRgfLttddofsolJYp9WcLe8mIV1BJ4WmTsRN+r3EUYg0gVvU3Qr2hQEVauxGgb7Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F238B606A337
	for <linux-ide@vger.kernel.org>; Thu,  3 Dec 2026 16:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F238B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f9.google.com with SMTP id 006d021491bc7-71be27ea3e6so76570eaf.0
        for <linux-ide@vger.kernel.org>; Thu, 03 Dec 2026 08:37:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315831; x=1796920631;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DoqKgoJeurZzZX76kJQlTkVhG3ubkRIUsdsUnLFjGUE=;
        b=JOSSWKSIwSuhdzjhRHPN1F3cun+z/UBOPpZ8LFXIo7jE9foPuoSTORtnZzKeJzlz9C
         2e5AznwUHZnrTYHsBm46mo5HFlrBNHwhiKteeNt4m/t5En82q4QGi6XVCyYmKesxyslP
         Zib09C9GpeKF1vDk8u/fe7PU/joP0QL9wkUpFF5wWTeyv64Zk3qMtnzBXnbTkDLnG12y
         GGRw0iKhJz0A4gci4cBWeaD2i39bt0PFnwiMvzvBDyGAZdmJgdexF1fHqiBEYXR7Croy
         Wxej1PkAFEas5/xh0JI/OGIinHdWDYMM3xzl3rksecR6iS5tgn9UYgx9UEpzo4umm/I8
         stjQ==
X-Forwarded-Encrypted: i=1; AL+hErGHkscs6wmH75NcXo62PEqJol3bUSTfvgtARY1LUoepaEiQ7qiy7fUqYti7TQ/xOgYfIbbCUN8ZhtY=@vger.kernel.org
X-Gm-Message-State: APuU4Z94EFeiRmhca7EYYo2DmICYrEE65Q5J41/6Jh8210mmFXZtC+22
	QpWBNZTv2g2n/SDapmWICDe+dq4A90CEVdCiA3X7UbZLnepA0/HZEt0A/jy6PqGj/t8=
X-Gm-Gg: AZFdTZcV2TarBXTiXHCaNjc8OYD1e7kvMiPgL6Zyel/AeFMp5NQqXKquzNtSS6L5lLm
	jNxpWDm2Q4dQZxi1uNkIvQo9xIEknW48UyR7z5jhBuVY+QkUp7F4FuA4z54NMk076W/yMdNDzDe
	C6wnROaL7dW5ktbi1/zufUx9HT1jZ01yCAyRsE3EU7AavL1Gnwe1OoZmuCSbfd9xG5Jteze74iE
	RsEVp4geghwrAnM1pNYLtQkyoiq/aDAACnqRhnPXvtrOm6URdNsKOX+qUVWcEDdrqYjkSt9VYac
	m3MSXjwlbqYzH+sPeHB3SwtQCH339QozRm5r06ulkNMZpyW5/3t/CojUdhwInHv36HVehp+wO+/
	lu6+GyQbIu4ePTCmz80R77C85QzF2aAp+7MVbpmDAMToPykPO9IO/U+yr6vfIPiWnxb+igK5QlJ
	nig3kc12qwLwVwcGgr8MLKqAvWMoiGxeKHCu0FPNppgpG7FQrorkcYMvEVk1GtSuNnD0nLWxU40
	+zgnfSTRqo1Npz5fVza+/f5RB5z1iiThd7/dUAfZDiBk41vf+Gef4J78YhwazmYrpHMq4CE0JGO
	Ygsz8zFWxkC+FOAWYkRJSXgJnw==
X-Received: by 2002:a05:6820:3394:10b0:71b:e3e7:82c8 with SMTP id 006d021491bc7-71be3e78bc4mr1278565eaf.46.1796315831017;
        Thu, 03 Dec 2026 08:37:11 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:28a1:c896:3ba3:13a1])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef14b2b4sm46974eaf.13.2026.12.03.08.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:37:10 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	Philipp Stanner <pstanner@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Vaibhav Gupta <vaibhavgupta40@gmail.com>
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI resume
Date: Thu,  3 Dec 2026 10:36:55 -0600
Message-ID: <20261203163655.312310-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203161435.GA814283@bhelgaas>
References: <20261203161435.GA814283@bhelgaas>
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

On Thu, Dec 03, 2026 at 10:14:35AM -0600, Bjorn Helgaas wrote:
> I think a better fix would be to remove ata_pci_device_do_resume() and
> a lot of the related PCI power management completely.  Most of that
> should be done by the PCI core itself, without involving the drivers.

Thanks Bjorn, and thanks Niklas for the offer to help. Moving libata
to generic power management sounds like the better fix. It touches
most of the PCI ATA drivers, and without PATA hardware to test on I
don't think I can do it justice, so I'll leave it to someone who can
test it rather than send a v2 of this one.

Weidong
