Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150241;
	b=0JkR3NOssen0WNpLbpXvSb8RYApiBgAhzQWHteW/Nfp6rRXapZHVBJ+JEUlM+oQIMMRL
	 pOxBG+D9IhTDyS5vLshbkO3NYdE6VTK66ob48BPfbUxxGh1oT0utsi0OXY197swKsKjrF
	 +Ue1gIwYoZpJrFfUWFsXwPo1bqRkQGorXuUYKI3RGlLSBJDd+aN2PGVFqiddOTmh8KFZ5
	 Cl6QYNp19F5jgV57xwSTY2UtZXHgqhRiycffvu5aOboY/5+YKui6tyo2WwHv65DqPI0wI
	 a1Vu4NprOEbvKw3fdLvQcAnz8phJ/fcPa56aIivFdRtap0sR1ukUVh2/q9PjeS5zaEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150241;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VnVhSrn2cIKq2VIfAU7YPXo5WkPFgVhVEdqRJGKSlUk=;
	b=NrrmH1qxo17KlUT1eb/7vxBTpFGznqI1pTmzm5Ugej4o2WthqHbJcd1qyah4MT+ym6Qu
	 nMYQMx/4fVf2aZ0o2bJHDloid5XCiKc1me7/5O+caVDzwDVYQV4uuN8WZxh36EGFnhwyB
	 W0OC0dwmPPZDZBgDHzlQtFV5duE2mftsGFrBsqJKWMP+V/ww8Zv7eTNVKeZP+A3eXFjI3
	 /rxP9YZ/CDyPKwYFCzn5kv0+Cnu7uYMAB40G/PzLqUUenuJOdHzomk0uRVfX9GM1UiqTn
	 vQFaFe/SkMArLu41D3Pai4tx7SIGvT8A0UosmBhg5aDIS32TBJ3ocq+O4jtmbATKgVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqwvqIvJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AED606A33B
	for <linux-ide@vger.kernel.org>; Tue,  1 Dec 2026 18:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqwvqIvJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77A81F0092F
	for <linux-ide@vger.kernel.org>; Tue,  1 Dec 2026 18:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150240;
	bh=VnVhSrn2cIKq2VIfAU7YPXo5WkPFgVhVEdqRJGKSlUk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MqwvqIvJPdteDyNzvN/EdH2z9WZWy7D//VGE3T+y54W4r/5U9sdjYc3shXI6a+8O/
	 7kFu7BpQ5XmO3FnYgu0OXOvr/ov3Qxk7810YKak/SIohJFZWNbDSpikGYMa5XVDwRm
	 Qd5ffBtQftZB1zpcUIhvrwmiOyqHCiL9cVDl6qfbtX+9kpwMgm3CM3yevsjGKKq9yX
	 BJnzU5C7Nfa8Imsf5PozMNJoC40ygmtk8S69+EaXqVMmV3zXdwk0LnV69e6LYcCl7s
	 ZUbUseEwmyGo+lyJv5B8A+SslWQDdKqmTO0soZPs5zOXtz4wqEpg1IgoK4BbX9lA7x
	 iE4TyEh8mN2qg==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be4fea434bso11278781e87.1
        for <linux-ide@vger.kernel.org>; Tue, 01 Dec 2026 10:37:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGtu8lz2UFW6Zjclp/V9IopnB4JhpLrTKf9JkI1df5aOWED4MqhulDE8UEJizy/C3DzUy6F6Lllgpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lc8mjj87lEZ7TUEGnTAn5jD0xWfMxBkqvcUY77f1Hrp8BeIEN
	u23lpmy8IwwtO6p7gEJyPGkjRsjLyQWO14DEAaaEk7qu391JQyTZpqoWUdFiWeAi8BiOfHoZql+
	Gt41oFTA1jSs3R2/H58yTWUGFUFmSTtY=
X-Received: by 2002:a05:6512:8391:b0:5c3:17b7:62cb with SMTP id
 2adb3069b0e04-5c317b76356mr4618548e87.34.1796150239570; Tue, 01 Dec 2026
 10:37:19 -0800 (PST)
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126214433.38317-1-artem122novak@gmail.com> <20261126214433.38317-5-artem122novak@gmail.com>
In-Reply-To: <20261126214433.38317-5-artem122novak@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:37:06 +0100
X-Gmail-Original-Message-ID: <CAD++jLnD=uzq83w+x4CvY=1YwvnJZyqghFRxRLd0wyyBkAiK2Q@mail.gmail.com>
X-Gm-Features: Aa3M54rAb1g627omP3sMFAU1aBGZupt-ZZwwzBkMCFYG3CafQusgcGQ6Ec9EMDg
Message-ID: <CAD++jLnD=uzq83w+x4CvY=1YwvnJZyqghFRxRLd0wyyBkAiK2Q@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] ata: sata_gemini: add missing newlines to error messages
To: Artem Novak <artem122novak@gmail.com>
Cc: dlemoal@kernel.org, cassel@kernel.org, linus.walleij@linaro.org, 
	viresh.kumar@linaro.org, linux-ide@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 10:44=E2=80=AFPM Artem Novak <artem122novak@gmail.c=
om> wrote:

> Terminate the SATA clock lookup error messages with newlines
> to keep kernel log messages properly separated.
>
> Signed-off-by: Artem Novak <artem122novak@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
