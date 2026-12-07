Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646872;
	b=DfbeYnjLDM7ta/o1LIWeo8TVm5w8mYtH37h16XL/tBdi2lwGaXxW6Ox9XqaS48+v8tRX
	 50rRDfImyEBsA/u5nKQLRN/28Dv99qqx8UlRtuKt+oSX2cu2AU1mD3cdi4zC8vJzqtK+V
	 8mYuviTnOdkV6gHVruxEAfR0Cry0t8Kao/Tkob+jcf2P+Ag7zAsxYGs7erYad668IvYHP
	 /bpQiCMlmvvcRG7Ht8zMGBycXPVD6E7pA6ujyOmdQ38Is4PpcWEFI4GKrpkfaraWSTaVe
	 9mkt65/gtluQG0rGPtrCdXCUSIC4W96MdSxIGV6wkX8lvsyC81xZzS34+Esnj+i5aaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646872;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ojvT7Qp2kG1T3IynFkcO1bexhjwAbHJioOz3VkomeHw=;
	b=nanuFO5X+Ar5jrx1xK5UKRgKkuff5otRWyBXiFxFl/H3iD8DeXtJ12Funyr+qyza2R3T
	 goQdUvMZVjrUKPvYTN7LwENv/eD3z0FsHwXTxq5CpswCRR/UkhqowNQzh375Rn8FcYCXl
	 u3bdXiDicvCi3OMlpihLSCbtNWj9uYXd9Bas+D7yGDVfCdpXI9NvA2Q15rJygbgw65O/I
	 s3xpvdENQcGFEEHtsqBHgcPETZzSehptmuJEbx2A75IGrWJz2TJc6fMBx2jBqmb7flZyh
	 1mOh69QGJfVrsNKClI4JiIap+P4/Vdf/VxysaZMbXC7se00ZZZa8BfPGuVCC/1+glcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IX8L85pg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645BF606A332
	for <linux-ide@vger.kernel.org>; Mon,  7 Dec 2026 12:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IX8L85pg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 515A71F00A07;
	Mon,  7 Dec 2026 12:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646872;
	bh=ojvT7Qp2kG1T3IynFkcO1bexhjwAbHJioOz3VkomeHw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IX8L85pgGINTNfQaaTwFFik8wpdRmya6EAIVQICd2Nlyh9qq0/3uP4ogct8Ho/96Q
	 pVKBUlwIdtk1Uh7oVGtQEUeJ1a+M9Pdzk8ZUcSEwyzLDBvMclh77PYQAueAZTsFYBi
	 NhqayD494GJx7eU7/vCmxOuQv4KZ4Uxb99EHe8N7w79DtLcUDwN+eQ9LUleX9AY6YK
	 fR+LFUoTHgqLktMT6oTm68f3zJqsAxRUcGofLfU2GptDbum3dsKP80PGOzpRJgYluk
	 iLj0bF3ZNfZncJrUV5riT6kDXG9m/i98gcXYoDxNVo2zwhXAdSPpdWsEzGD9j8c9tD
	 vfmG54MOhZsWQ==
From: Niklas Cassel <cassel@kernel.org>
To: linux-ide@vger.kernel.org, Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>, Viresh Kumar <vireshk@kernel.org>
In-Reply-To: <20261207032825.18486-1-enelsonmoore@gmail.com>
References: <20261207032825.18486-1-enelsonmoore@gmail.com>
Subject: Re: [PATCH] ata: replace GPLv2 license headers with
 SPDX-License-Identifier
Message-Id: <179664687107.3046236.3169879045065596278.b4-ty@kernel.org>
Date: Mon, 07 Dec 2026 13:34:31 +0100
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

On Sun, 06 Dec 2026 19:28:23 -0800, Ethan Nelson-Moore wrote:
> A few files in drivers/ata contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to remove the file name from the
> header of two files, which is bad form.
> 
> These changes were largely scripted.
> 
> [...]

Applied to libata/linux.git (for-7.5), thanks!

[1/1] ata: replace GPLv2 license headers with SPDX-License-Identifier
      https://git.kernel.org/libata/linux/c/2cdba46a

Kind regards,
Niklas

