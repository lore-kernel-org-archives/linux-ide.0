Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162106;
	b=H7/h2zmwhX/hr18DgakJTaJVY51myhGFB5LsjxOWoacpCmcGrRU89TtB8LUt62dKutfJ
	 LclHJG1Cpc2ZBkqV1d5BFA2GaGzOO7/t00qZ4FceruokB2DdGVczpChxtzN7Dk2/K6WeD
	 ZygXgCEecF7b+u6or6HKUrSrDmPyH1euzd1QdhsLvAdHNF8ixqpuoTHlqleB+PqrhpQhP
	 cXlr5IHpIt+KoF9B9aITkpWdlOQpadd0gRXmy36SRn0FWGEocJWD5Pbp7IcusBrbIxnaA
	 ZB768otXG82kvtFO7Siup+kCpKuJd9uh+NU4N0Il1BJSqO+1kQdPDFFfr8q8Lo4KT5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162106;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Tn+HL58tgI7VfuG6Rf6ZGdmG2bByl64QVJTdyfrFic=;
	b=itZD+EJSWiMpqv0wvbWk2fP5LLu2LJOL4cjxX5sahB4QsOlwz5Mve01pnM0sWyMrdRbq
	 fEam8R1jlFNoWOrqTAxg9I49SKiyaosq1TKAeZUIiC817tFqg/VVAX4VGNshn+KwfV6vG
	 KKMtBWcU7suOSxKR2/M3PQr6EB+VysxzMB3xfUYFn2/Y/bdWEaQixbGXGZB2PIiHEaVRH
	 kW9zMD3fQ/SObAg9DJoCNwwUBndwDl+xPlEsgSeYpJTMQus06fFUrEdN9u5hhgS3j5q+r
	 LwlSPvCWxbuDEmHgUMEzqSjm50J3rFVw2T3tnwY17P8neJxKqj+D3dVJGvDnzndHm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axuyInqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B55A606A31D
	for <linux-ide@vger.kernel.org>; Sun, 13 Dec 2026 11:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axuyInqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC6201F01562;
	Sun, 13 Dec 2026 11:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162106;
	bh=/Tn+HL58tgI7VfuG6Rf6ZGdmG2bByl64QVJTdyfrFic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=axuyInqEfmP8AMXmRLZqv/oQqIrtAWamkng0ege/Y9PZhZjrketmBOwOMyj0b6Fwh
	 T8ZbY4gw/YeapzwdJ0tKFuwan8XKUozC8Xjwe4LKntIB8xn8qV9HLmTY2M4JZ+J+jS
	 RaPG6/Hp9sGW332hu5MsCFYkmHUWimMUcHvUHgQaGcElIEr/Y+JCG8CyVLqjObqwvx
	 oQoNnh7qPiPddUtlCILFMkFmQS55QN6R64q3rtHLXlRHHvFWhfOp6k8aridsQS03FI
	 xUmIwXQo5e87FDo9Ch/HiKVIsTPZ+9tmX9UL/5tryspuyqBjuf5yb7xQixxGywqpOc
	 DcgcxHgkVDOGw==
Message-ID: <sashiko-outbox-266728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH next] ahci: Fix ahci_led_show() to actually return the
 status of all the leds
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Laight" <david.laight.linux@gmail.com>, linux-ide@vger.kernel.org
Cc: dlemoal@kernel.org, cassel@kernel.org
In-Reply-To: <20261213113437.1425558-1-david.laight.linux@gmail.com>
References: <20261213113437.1425558-1-david.laight.linux@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:41:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ahci: malformed Fixes trailers and code-move commit cited
- [Low] ahci: commit message misstates sprintf() and libahci.c
--

commit f6f62706008d089707a86800a7ce1501d23f6149
Author: David Laight <david.laight.linux@gmail.com>

> ahci: Fix ahci_led_show() to actually return the status of all the leds
>
> The code loops through the links and calls printf() for each.
> The return value is the total number of bytes written by all the printf()
> but they all write to the start of the buffer.
> Replace the printf() with sysfs_emit_at() so the full output is generated.
>
> If the output buffer isn't zeroed (I think it is in current kernels)
> then the read may leak random kernel memory following the first '\0'.
>
> This has been broken since the code was added in 2008.
> Clearly unused! The output isn't even that useful, with multiple 'links'
> (whatever they are) you need the link number as well as the led value.
> Compare with the led_store() code which extracts the link number
> from high bites of the value (why isn't it "link:value" ??).
>
> The code was moved from ahci.c to libata.h in 2010.

[Severity: Low]
The commit message refers to printf() rather than sprintf(), and says the
code was moved to libata.h rather than drivers/ata/libahci.c.

> I've put fixes tags for both.
>
> Kernels that don't contain 2efc459d06f1 which adds sysfs_emit_at()
> (from 2020) will need a different fix.
>
> Fixes: "18f7ba4c2f4b" ("libata/ahci: enclosure management support")
> Fixes: "365cfa1ed5a3" ("ahci: Move generic code into libahci")
> Signed-off-by: David Laight <david.laight.linux@gmail.com>

[Severity: Low]
Both Fixes: tags quote the commit sha, which breaks standard trailer
parsing.  Also, commit 365cfa1ed5a3 ("ahci: Move generic code into libahci")
only moved the code without functional changes, so this should use a single
tag:

  Fixes: 18f7ba4c2f4b ("libata/ahci: enclosure management support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113437.1425=
558-1-david.laight.linux@gmail.com?part=3D1
