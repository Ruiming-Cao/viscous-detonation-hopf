import Round2uBatch2410Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2410G144 : Budget r2410Packed 2410 r2410Den 2304 16 1 := by decide +kernel
private theorem r2410G145 : Budget r2410Packed 2410 r2410Den 2320 16 1 := by decide +kernel
private theorem r2410G146 : Budget r2410Packed 2410 r2410Den 2336 16 1 := by decide +kernel
private theorem r2410G147 : Budget r2410Packed 2410 r2410Den 2352 16 1 := by decide +kernel
private theorem r2410G148 : Budget r2410Packed 2410 r2410Den 2368 16 5 := by decide +kernel
private theorem r2410G149 : Budget r2410Packed 2410 r2410Den 2384 16 60 := by decide +kernel
private theorem r2410G150 : Budget r2410Packed 2410 r2410Den 2400 16 66 := by decide +kernel
private theorem r2410G151 : Budget r2410Packed 2410 r2410Den 2416 16 34 := by decide +kernel
private theorem r2410G152 : Budget r2410Packed 2410 r2410Den 2432 16 49 := by decide +kernel
private theorem r2410G153 : Budget r2410Packed 2410 r2410Den 2448 16 25 := by decide +kernel
private theorem r2410G154 : Budget r2410Packed 2410 r2410Den 2464 16 28 := by decide +kernel
private theorem r2410G155 : Budget r2410Packed 2410 r2410Den 2480 16 37 := by decide +kernel
private theorem r2410G156 : Budget r2410Packed 2410 r2410Den 2496 16 40 := by decide +kernel
private theorem r2410G157 : Budget r2410Packed 2410 r2410Den 2512 16 36 := by decide +kernel
private theorem r2410G158 : Budget r2410Packed 2410 r2410Den 2528 16 56 := by decide +kernel
private theorem r2410G159 : Budget r2410Packed 2410 r2410Den 2544 16 91 := by decide +kernel
private theorem r2410G160 : Budget r2410Packed 2410 r2410Den 2560 16 36 := by decide +kernel
private theorem r2410G161 : Budget r2410Packed 2410 r2410Den 2576 16 98 := by decide +kernel
private theorem r2410G162 : Budget r2410Packed 2410 r2410Den 2592 16 170 := by decide +kernel
private theorem r2410G163 : Budget r2410Packed 2410 r2410Den 2608 16 152 := by decide +kernel
private theorem r2410G164 : Budget r2410Packed 2410 r2410Den 2624 16 229 := by decide +kernel
private theorem r2410G165 : Budget r2410Packed 2410 r2410Den 2640 16 216 := by decide +kernel
private theorem r2410G166 : Budget r2410Packed 2410 r2410Den 2656 16 357 := by decide +kernel
private theorem r2410G167 : Budget r2410Packed 2410 r2410Den 2672 16 257 := by decide +kernel
private theorem r2410G168 : Budget r2410Packed 2410 r2410Den 2688 16 7 := by decide +kernel
private theorem r2410G169 : Budget r2410Packed 2410 r2410Den 2704 4 0 := by decide +kernel
private theorem r2410S2304N32 : Budget r2410Packed 2410 r2410Den 2304 32 2 := @join r2410Packed 2410 r2410Den 2304 16 16 1 1 r2410G144 r2410G145
private theorem r2410S2336N32 : Budget r2410Packed 2410 r2410Den 2336 32 2 := @join r2410Packed 2410 r2410Den 2336 16 16 1 1 r2410G146 r2410G147
private theorem r2410S2368N32 : Budget r2410Packed 2410 r2410Den 2368 32 65 := @join r2410Packed 2410 r2410Den 2368 16 16 5 60 r2410G148 r2410G149
private theorem r2410S2400N32 : Budget r2410Packed 2410 r2410Den 2400 32 100 := @join r2410Packed 2410 r2410Den 2400 16 16 66 34 r2410G150 r2410G151
private theorem r2410S2432N32 : Budget r2410Packed 2410 r2410Den 2432 32 74 := @join r2410Packed 2410 r2410Den 2432 16 16 49 25 r2410G152 r2410G153
private theorem r2410S2464N32 : Budget r2410Packed 2410 r2410Den 2464 32 65 := @join r2410Packed 2410 r2410Den 2464 16 16 28 37 r2410G154 r2410G155
private theorem r2410S2496N32 : Budget r2410Packed 2410 r2410Den 2496 32 76 := @join r2410Packed 2410 r2410Den 2496 16 16 40 36 r2410G156 r2410G157
private theorem r2410S2528N32 : Budget r2410Packed 2410 r2410Den 2528 32 147 := @join r2410Packed 2410 r2410Den 2528 16 16 56 91 r2410G158 r2410G159
private theorem r2410S2560N32 : Budget r2410Packed 2410 r2410Den 2560 32 134 := @join r2410Packed 2410 r2410Den 2560 16 16 36 98 r2410G160 r2410G161
private theorem r2410S2592N32 : Budget r2410Packed 2410 r2410Den 2592 32 322 := @join r2410Packed 2410 r2410Den 2592 16 16 170 152 r2410G162 r2410G163
private theorem r2410S2624N32 : Budget r2410Packed 2410 r2410Den 2624 32 445 := @join r2410Packed 2410 r2410Den 2624 16 16 229 216 r2410G164 r2410G165
private theorem r2410S2656N32 : Budget r2410Packed 2410 r2410Den 2656 32 614 := @join r2410Packed 2410 r2410Den 2656 16 16 357 257 r2410G166 r2410G167
private theorem r2410S2688N20 : Budget r2410Packed 2410 r2410Den 2688 20 7 := @join r2410Packed 2410 r2410Den 2688 16 4 7 0 r2410G168 r2410G169
private theorem r2410S2304N64 : Budget r2410Packed 2410 r2410Den 2304 64 4 := @join r2410Packed 2410 r2410Den 2304 32 32 2 2 r2410S2304N32 r2410S2336N32
private theorem r2410S2368N64 : Budget r2410Packed 2410 r2410Den 2368 64 165 := @join r2410Packed 2410 r2410Den 2368 32 32 65 100 r2410S2368N32 r2410S2400N32
private theorem r2410S2432N64 : Budget r2410Packed 2410 r2410Den 2432 64 139 := @join r2410Packed 2410 r2410Den 2432 32 32 74 65 r2410S2432N32 r2410S2464N32
private theorem r2410S2496N64 : Budget r2410Packed 2410 r2410Den 2496 64 223 := @join r2410Packed 2410 r2410Den 2496 32 32 76 147 r2410S2496N32 r2410S2528N32
private theorem r2410S2560N64 : Budget r2410Packed 2410 r2410Den 2560 64 456 := @join r2410Packed 2410 r2410Den 2560 32 32 134 322 r2410S2560N32 r2410S2592N32
private theorem r2410S2624N64 : Budget r2410Packed 2410 r2410Den 2624 64 1059 := @join r2410Packed 2410 r2410Den 2624 32 32 445 614 r2410S2624N32 r2410S2656N32
private theorem r2410S2304N128 : Budget r2410Packed 2410 r2410Den 2304 128 169 := @join r2410Packed 2410 r2410Den 2304 64 64 4 165 r2410S2304N64 r2410S2368N64
private theorem r2410S2432N128 : Budget r2410Packed 2410 r2410Den 2432 128 362 := @join r2410Packed 2410 r2410Den 2432 64 64 139 223 r2410S2432N64 r2410S2496N64
private theorem r2410S2560N128 : Budget r2410Packed 2410 r2410Den 2560 128 1515 := @join r2410Packed 2410 r2410Den 2560 64 64 456 1059 r2410S2560N64 r2410S2624N64
private theorem r2410S2304N256 : Budget r2410Packed 2410 r2410Den 2304 256 531 := @join r2410Packed 2410 r2410Den 2304 128 128 169 362 r2410S2304N128 r2410S2432N128
private theorem r2410S2560N148 : Budget r2410Packed 2410 r2410Den 2560 148 1522 := @join r2410Packed 2410 r2410Den 2560 128 20 1515 7 r2410S2560N128 r2410S2688N20
private theorem r2410S2304N404 : Budget r2410Packed 2410 r2410Den 2304 404 2053 := @join r2410Packed 2410 r2410Den 2304 256 148 531 1522 r2410S2304N256 r2410S2560N148
theorem r2410Part3 : Budget r2410Packed 2410 r2410Den 2304 404 2053 := r2410S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
