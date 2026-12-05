import Round2uBatch2558Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2558G144 : Budget r2558Packed 2558 r2558Den 2304 16 1 := by decide +kernel
private theorem r2558G145 : Budget r2558Packed 2558 r2558Den 2320 16 1 := by decide +kernel
private theorem r2558G146 : Budget r2558Packed 2558 r2558Den 2336 16 1 := by decide +kernel
private theorem r2558G147 : Budget r2558Packed 2558 r2558Den 2352 16 1 := by decide +kernel
private theorem r2558G148 : Budget r2558Packed 2558 r2558Den 2368 16 4 := by decide +kernel
private theorem r2558G149 : Budget r2558Packed 2558 r2558Den 2384 16 142 := by decide +kernel
private theorem r2558G150 : Budget r2558Packed 2558 r2558Den 2400 16 179 := by decide +kernel
private theorem r2558G151 : Budget r2558Packed 2558 r2558Den 2416 16 184 := by decide +kernel
private theorem r2558G152 : Budget r2558Packed 2558 r2558Den 2432 16 104 := by decide +kernel
private theorem r2558G153 : Budget r2558Packed 2558 r2558Den 2448 16 129 := by decide +kernel
private theorem r2558G154 : Budget r2558Packed 2558 r2558Den 2464 16 67 := by decide +kernel
private theorem r2558G155 : Budget r2558Packed 2558 r2558Den 2480 16 62 := by decide +kernel
private theorem r2558G156 : Budget r2558Packed 2558 r2558Den 2496 16 93 := by decide +kernel
private theorem r2558G157 : Budget r2558Packed 2558 r2558Den 2512 16 118 := by decide +kernel
private theorem r2558G158 : Budget r2558Packed 2558 r2558Den 2528 16 64 := by decide +kernel
private theorem r2558G159 : Budget r2558Packed 2558 r2558Den 2544 16 162 := by decide +kernel
private theorem r2558G160 : Budget r2558Packed 2558 r2558Den 2560 16 192 := by decide +kernel
private theorem r2558G161 : Budget r2558Packed 2558 r2558Den 2576 16 164 := by decide +kernel
private theorem r2558G162 : Budget r2558Packed 2558 r2558Den 2592 16 410 := by decide +kernel
private theorem r2558G163 : Budget r2558Packed 2558 r2558Den 2608 16 530 := by decide +kernel
private theorem r2558G164 : Budget r2558Packed 2558 r2558Den 2624 16 302 := by decide +kernel
private theorem r2558G165 : Budget r2558Packed 2558 r2558Den 2640 16 744 := by decide +kernel
private theorem r2558G166 : Budget r2558Packed 2558 r2558Den 2656 16 618 := by decide +kernel
private theorem r2558G167 : Budget r2558Packed 2558 r2558Den 2672 16 899 := by decide +kernel
private theorem r2558G168 : Budget r2558Packed 2558 r2558Den 2688 16 20 := by decide +kernel
private theorem r2558G169 : Budget r2558Packed 2558 r2558Den 2704 4 0 := by decide +kernel
private theorem r2558S2304N32 : Budget r2558Packed 2558 r2558Den 2304 32 2 := @join r2558Packed 2558 r2558Den 2304 16 16 1 1 r2558G144 r2558G145
private theorem r2558S2336N32 : Budget r2558Packed 2558 r2558Den 2336 32 2 := @join r2558Packed 2558 r2558Den 2336 16 16 1 1 r2558G146 r2558G147
private theorem r2558S2368N32 : Budget r2558Packed 2558 r2558Den 2368 32 146 := @join r2558Packed 2558 r2558Den 2368 16 16 4 142 r2558G148 r2558G149
private theorem r2558S2400N32 : Budget r2558Packed 2558 r2558Den 2400 32 363 := @join r2558Packed 2558 r2558Den 2400 16 16 179 184 r2558G150 r2558G151
private theorem r2558S2432N32 : Budget r2558Packed 2558 r2558Den 2432 32 233 := @join r2558Packed 2558 r2558Den 2432 16 16 104 129 r2558G152 r2558G153
private theorem r2558S2464N32 : Budget r2558Packed 2558 r2558Den 2464 32 129 := @join r2558Packed 2558 r2558Den 2464 16 16 67 62 r2558G154 r2558G155
private theorem r2558S2496N32 : Budget r2558Packed 2558 r2558Den 2496 32 211 := @join r2558Packed 2558 r2558Den 2496 16 16 93 118 r2558G156 r2558G157
private theorem r2558S2528N32 : Budget r2558Packed 2558 r2558Den 2528 32 226 := @join r2558Packed 2558 r2558Den 2528 16 16 64 162 r2558G158 r2558G159
private theorem r2558S2560N32 : Budget r2558Packed 2558 r2558Den 2560 32 356 := @join r2558Packed 2558 r2558Den 2560 16 16 192 164 r2558G160 r2558G161
private theorem r2558S2592N32 : Budget r2558Packed 2558 r2558Den 2592 32 940 := @join r2558Packed 2558 r2558Den 2592 16 16 410 530 r2558G162 r2558G163
private theorem r2558S2624N32 : Budget r2558Packed 2558 r2558Den 2624 32 1046 := @join r2558Packed 2558 r2558Den 2624 16 16 302 744 r2558G164 r2558G165
private theorem r2558S2656N32 : Budget r2558Packed 2558 r2558Den 2656 32 1517 := @join r2558Packed 2558 r2558Den 2656 16 16 618 899 r2558G166 r2558G167
private theorem r2558S2688N20 : Budget r2558Packed 2558 r2558Den 2688 20 20 := @join r2558Packed 2558 r2558Den 2688 16 4 20 0 r2558G168 r2558G169
private theorem r2558S2304N64 : Budget r2558Packed 2558 r2558Den 2304 64 4 := @join r2558Packed 2558 r2558Den 2304 32 32 2 2 r2558S2304N32 r2558S2336N32
private theorem r2558S2368N64 : Budget r2558Packed 2558 r2558Den 2368 64 509 := @join r2558Packed 2558 r2558Den 2368 32 32 146 363 r2558S2368N32 r2558S2400N32
private theorem r2558S2432N64 : Budget r2558Packed 2558 r2558Den 2432 64 362 := @join r2558Packed 2558 r2558Den 2432 32 32 233 129 r2558S2432N32 r2558S2464N32
private theorem r2558S2496N64 : Budget r2558Packed 2558 r2558Den 2496 64 437 := @join r2558Packed 2558 r2558Den 2496 32 32 211 226 r2558S2496N32 r2558S2528N32
private theorem r2558S2560N64 : Budget r2558Packed 2558 r2558Den 2560 64 1296 := @join r2558Packed 2558 r2558Den 2560 32 32 356 940 r2558S2560N32 r2558S2592N32
private theorem r2558S2624N64 : Budget r2558Packed 2558 r2558Den 2624 64 2563 := @join r2558Packed 2558 r2558Den 2624 32 32 1046 1517 r2558S2624N32 r2558S2656N32
private theorem r2558S2304N128 : Budget r2558Packed 2558 r2558Den 2304 128 513 := @join r2558Packed 2558 r2558Den 2304 64 64 4 509 r2558S2304N64 r2558S2368N64
private theorem r2558S2432N128 : Budget r2558Packed 2558 r2558Den 2432 128 799 := @join r2558Packed 2558 r2558Den 2432 64 64 362 437 r2558S2432N64 r2558S2496N64
private theorem r2558S2560N128 : Budget r2558Packed 2558 r2558Den 2560 128 3859 := @join r2558Packed 2558 r2558Den 2560 64 64 1296 2563 r2558S2560N64 r2558S2624N64
private theorem r2558S2304N256 : Budget r2558Packed 2558 r2558Den 2304 256 1312 := @join r2558Packed 2558 r2558Den 2304 128 128 513 799 r2558S2304N128 r2558S2432N128
private theorem r2558S2560N148 : Budget r2558Packed 2558 r2558Den 2560 148 3879 := @join r2558Packed 2558 r2558Den 2560 128 20 3859 20 r2558S2560N128 r2558S2688N20
private theorem r2558S2304N404 : Budget r2558Packed 2558 r2558Den 2304 404 5191 := @join r2558Packed 2558 r2558Den 2304 256 148 1312 3879 r2558S2304N256 r2558S2560N148
theorem r2558Part3 : Budget r2558Packed 2558 r2558Den 2304 404 5191 := r2558S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
