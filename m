Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968337;
	b=B2feuniqnGShVAiTpjQT6Y7N3gZ3n9JVGarDaG/flpq14UQ7W6KyV1ymmUZXMgZyeBrC
	 nbbBS7hloOuPGQXN69SNgGLlol6ugpKrcSk/BGQlzo9atL6jV7IpmAat0Nf1aTJErzp8r
	 0+WXDxOE8r6GidfVopYEEvmwst68bDhYWYZQShw1dEGurSgQGpGrARStdosT98uDRpMNt
	 AXNxkDUJ9YB6QpU/fC+uLUJPTOPCpG7UP9npjinDJDKzugn0LLu/2tfWqHuWofZnC5ivV
	 9BTlQ8KTVBJu9GfQ9uvOiORRF6dHQyFDbFfk248kUiUCaLukIcEfAkvqaQE+RNnJqgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968337;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=B5o2nY2HkS2r0y0zsGJ5BuZYQ5meFtXlAV6b3pR+h0A=;
	b=yZc2+4Yrcq5EAzYDZ1LT6J4N4ntuE4G9uv1IpFPRB+kZacStzvZ0J0ON2OUxkzDuijQp
	 imS/Z54YWWdcqRvBa22Hm1+Rs0LVgVJdpU6we+s93IIa/sqNMaB9yjtq/jxC5VS7IUnVL
	 z60QAhGaNipis7dlD7GTy2BliLIw5Wnt+eA7eL29/f4SAfPF5I8Qp08eMT15AFyAAepTx
	 vOLstI9P2e6PzzPnttja4FDX3hLnYuOFuz/wWiTCX7G2aYAl5L58PG7xn57q4BP/O07aA
	 4n5ZkdqWHdqL+tbc8jBOLYCLFEfdHCuxdXh4qHK+PGT2U5CORe4bc4KfSbnDaLNCt5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrzDSf9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E32A606A31A
	for <linux-ide@vger.kernel.org>; Fri, 11 Dec 2026 05:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrzDSf9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 140F91F0093B;
	Fri, 11 Dec 2026 05:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796968336;
	bh=B5o2nY2HkS2r0y0zsGJ5BuZYQ5meFtXlAV6b3pR+h0A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CrzDSf9jAvbrT1zGjtcYkx+UCwilQ0dpNIoIE9I1SVFtyEvV9Pn69jviQIkyk/j46
	 j8ELMSlHaAcPOpoju7BtM/pjwQZ6S0KyKdBpuuyb606JCGLVcgHczCs5HlQGYEHHYK
	 fzfEGIqX6ToLg+AaFAPvK7LxeWhZ1enQZfhMy4rofHtZbWU0Oyg9zFlHJ6O7oMYII9
	 XeMNZK+rrG77urRVhDsj2XzoSTXfArsCFlF6J05Ug2gBzOxj2rOxmMwa4n2LSnhlAd
	 iOPOTBA+ypfwLpiN6oA9H8q7CSc+kpj0BhlxWdq03QgLEWfaJ9IZuWWSxeqJMd2LCI
	 xrl038NSQQFTQ==
From: Niklas Cassel <cassel@kernel.org>
To: Damien Le Moal <dlemoal@kernel.org>, 
 Dmitry Antipov <dmantipov@yandex.ru>
Cc: linux-ide@vger.kernel.org
In-Reply-To: <20261210135543.3610001-1-dmantipov@yandex.ru>
References: <20261210135543.3610001-1-dmantipov@yandex.ru>
Subject: Re: [PATCH v2] ata: cleanup struct ata_queued_cmd
Message-Id: <179696833581.546768.13080522796511701899.b4-ty@kernel.org>
Date: Fri, 11 Dec 2026 06:52:15 +0100
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3

On Thu, 10 Dec 2026 16:55:43 +0300, Dmitry Antipov wrote:
> Since the last user of 'sgent' field goes away in commit ff8072d589dc
> ("ata: libata: remove references to non-existing error_handler()"),
> remove this leftover from 'struct ata_queued_cmd'. Alongside with
> converting 'flags' to 'unsigned int' (which is pretty enough to hold
> all existing ATA_QCFLAG values), this shrinks 'struct ata_queued_cmd'
> by 40 bytes (including implicit 4-byte padding as noticed by pahole).
> Adjust format specifier in pata_macio_qc_prep() to match type as well.
> 
> [...]

Applied to libata/linux.git (for-7.5), thanks!

[1/1] ata: cleanup struct ata_queued_cmd
      https://git.kernel.org/libata/linux/c/9616503a

Kind regards,
Niklas

