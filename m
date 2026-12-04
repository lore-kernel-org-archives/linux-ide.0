Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418575;
	b=UVsgsXpArpzALS2I1c5xpNwyCvQkxC8Y1UUkeTrO+Ly8Whm2WSlUO6HZ7aWQOIThf+rL
	 L7ylff6U5Rs1usdyRGACnj7xDXsI1d/o2aSZZMnaKCJQt7HtCT37gwVdSexCtVbXSQYH+
	 pgf4Fhv1PdfFTlSWVQasesKMOlSsgiruj+2umRsn+xNfHyrBQeLrJ5YHdkeych1VL1Oa6
	 nJHbaYIAujDxXVU/h7jV3Bk1OstOKZZ0rv10bO2WTSN2ssvpoePu35Tx1XZAU+3RemZlY
	 W0IOeg38g4IV7O7HHtjhvo+XZjvMM5frkVKzoUBUsPun3g3M1cyFW1eNJ8bg9ThITiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418575;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=K/SOvWw7vvmx9sMGOYtQBiU2fIzA1El9vB1zh831JvY=;
	b=VhQoC/kgKzWssdGDzr7geELh6urgSsXRokf+6X7NCoRfhluXD3G+IPhaGtDB+3XFgLJG
	 CIw+ynR3X2Dp+7UqUOBdRu8bHvjnWtT7BiJnXCksQY7NtlAySzn896kYAqgvtbA9QvKmU
	 qbX+6HdqbEmhFD1vD1JulSjPY0bwj5JyBGW9QxDNrezdFq7+esdETtzTVmC3gp3X0w+CY
	 lU1Q0q0Zy5MAu9iXpCgFNd+VWmv8FvsZp+KqsMxrTDAALLmyqlJuc4SjNkw0o2UF2/uZ3
	 3XqWI6UVvkENwFjT2eboFvRyAP48wvfYuC+/vKZS1QjONIxCI1lMERH+YkZ9kDJ8csA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FBD606A334
	for <linux-ide@vger.kernel.org>; Fri,  4 Dec 2026 21:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FBD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862aa241d77so580914a34.0
        for <linux-ide@vger.kernel.org>; Fri, 04 Dec 2026 13:09:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418574; x=1797023374;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/SOvWw7vvmx9sMGOYtQBiU2fIzA1El9vB1zh831JvY=;
        b=QrVDv/JcqwiggaDGoI5jz5UjDLtmDYllcW9kLGWiAOalnYKCFVDzMgkzCoevb8mBDJ
         EKTQUYVjvplYaPzonZz/ftwoErP8mSBiyOmT+Di5SQZaMwGVKgOnUe4HiFqwBZmpUu5Z
         N5NgyYa2Yy1jvK+agj6HosRtmKgmvQAPo5xKh6fIf5ccXkvepY0lkQfWMyu18BALUD9/
         BRfVX3c0bDEQDKi75RfYsFoTlyCoiMfMc8kwiLJkyg4c3Aew6COhEdqxespnRontbG29
         f21JmE3RpTHLufrW2+3U+HeAVK/APsJ/pV0b3G6hciGFWCBkqR41cOEhn1nsyBFJ4dqN
         /e+g==
X-Forwarded-Encrypted: i=1; AL+hErGUcr15q6jS1NbCt5M5M4qz6zJZt+bnl3Q+EzDr5RyDbfVmmZKCND78E5BtNk8EQW1IS3BPw94+BlE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D/RO/kpaUV522/vClYOTQUTCBhVSlQw9TmhQv7E5kUBNvREqo
	t44yMRijYfYnGJord3FfCAsV1mC/CSMMrn/LW2su+cKmPQhLBf0SqKK2
X-Gm-Gg: AZFdTZfHanAQuzKW5AZsYUNCc2SCwgmbvCaN2xfdYa8Jcq8x28fSrPubvfjyyeXq923
	Wv/4Ksvp183vCdRSZqwSM1FU+YD0LNvhfjbZLF//BNER/gyastqKWXb31m5NKhUfY5WZszh2wqZ
	utgcw/P1F/Vt8ycVNTq8b7cBBPDIbVGRL0YKRmBe4CEm8KzM3Ad9AdWSsbZeXlPx5qR6sQjHH4d
	Vo4ym6lBiW0Znr1klZa3XuG1mhnIKFhM4vdjmB9o/xrjZ6nSY74P/qXxOPDeFJYeRShJHCIrjLN
	5pZgPjP/wsGvUT3ynfTShfdPiwpdXyug4bM5qj1lU05rL5VgnF+omiIu09XQsVq1z8EL1EZRpFf
	ESIJTxMakZ6hgfF2wvB7C4zAbx7Hb2Ni5JFyqwP2PhAZtT5zQJkzu3KF0rBO19PHhg9KA6NUvJi
	+qnC2Cbfbc/eFxjtf07k9nCX/oDqNkT+h7v7aAv68nP6NCe85Ovw+fwn46eI8Qwc6UWKGWHyJwx
	yxbx2SA68KctfUPy6yz4ckI/kTu6btFPf0rLvxJ0kEcnqcNVSkM54jsE7B1hEcnrTi+4bjUMxKn
	aMQFCxcm3RhD+RRdcI4n6c0U
X-Received: by 2002:a05:6820:1c87:b0:71a:ff0f:27d3 with SMTP id 006d021491bc7-71bf20938a5mr2701730eaf.68.1796418573958;
        Fri, 04 Dec 2026 13:09:33 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:b777:13a9:cdaf:56a])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm2940475a34.21.2026.12.04.13.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:09:33 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Vaibhav Gupta <vaibhavgupta40@gmail.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	Philipp Stanner <pstanner@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI resume
Date: Fri,  4 Dec 2026 15:09:29 -0600
Message-ID: <20261204210929.1556916-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axMPQyzeo9g6LTfE@gmail.com>
References: <axMPQyzeo9g6LTfE@gmail.com>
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

On Fri, Dec 04, 2026 at 08:06:43PM +0100, Vaibhav Gupta wrote:
> One good starting
> point would be to test my patches on a VM via QEMU device. If you would
> like to, you can do that testing.

Thanks for the offer, Vaibhav. My setup can only emulate the PIIX
controller, and I'm afraid I won't have time to take on the testing
either, so I'll have to pass on this one.

Weidong
